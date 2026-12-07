import {onSchedule} from "firebase-functions/v2/scheduler";
import * as admin from "firebase-admin";
import {GRADUATED_CATEGORIES, STATE_TO_REGION} from "./common";

if (!admin.apps.length) {
  admin.initializeApp();
}

const db = admin.firestore();

interface RegionDataAccumulator {
  regionName: string;
  locationIds: Set<string>;
  classesCount: number;
  professorsSet: Set<string>;
  activeStudentsSet: Set<string>;
  beltCounts: Record<string, number>;
  graduatedCount: number;
  eventsCount: number;
  subscriptionsCount: number;
  totalRevenue: number;
  paymentMethods: Record<string, number>;
}

const createInitialRegionAccumulator = (
  name: string,
): RegionDataAccumulator => ({
  regionName: name,
  locationIds: new Set<string>(),
  classesCount: 0,
  professorsSet: new Set<string>(),
  activeStudentsSet: new Set<string>(),
  beltCounts: {},
  graduatedCount: 0,
  eventsCount: 0,
  subscriptionsCount: 0,
  totalRevenue: 0,
  paymentMethods: {},
});

export const generateMonthlyRegionalMetrics = onSchedule(
  {
    schedule: "0 0 1 * *", // 1º dia de cada mês à meia-noite
    timeZone: "America/Sao_Paulo",
    memory: "512MiB",
    timeoutSeconds: 300,
  },
  async () => {
    console.log("Iniciando processamento de métricas regionais...");

    const regionStore: Record<string, RegionDataAccumulator> = {
      sul: createInitialRegionAccumulator("Sul"),
      sudeste: createInitialRegionAccumulator("Sudeste"),
      centro_oeste: createInitialRegionAccumulator("Centro-Oeste"),
      nordeste: createInitialRegionAccumulator("Nordeste"),
      norte: createInitialRegionAccumulator("Norte"),
    };

    // 1. Carregar Localizações e Mapear por ID
    const locationRegionMap: Record<string, string> = {};
    const locationsSnap = await db.collection("locations").get();

    locationsSnap.forEach((doc) => {
      const data = doc.data();
      const state = data.state || "";
      const regionKey = STATE_TO_REGION[state] || "sul";
      locationRegionMap[doc.id] = regionKey;
      regionStore[regionKey].locationIds.add(doc.id);
    });

    // 2. Processar Turmas, Professores e Alunos
    const classesSnap = await db.collection("classes").get();

    for (const classDoc of classesSnap.docs) {
      const classData = classDoc.data();
      const locationId = classData.locationId;
      const regionKey = locationRegionMap[locationId] || "sul";
      const region = regionStore[regionKey];

      const classMembers = await db
        .collection("classes")
        .doc(classDoc.id)
        .collection("students")
        .get();

      region.classesCount += 1;

      // Mapear Professor
      if (classData.professor?.professorId) {
        region.professorsSet.add(classData.professor.professorId);
      }

      // Mapear Alunos e Cordas
      classMembers.docs.forEach((memberDoc) => {
        const member = memberDoc.data();
        region.activeStudentsSet.add(memberDoc.id);

        if (typeof member.belt === "string" && member.belt) {
          const beltUpper = member.belt.toUpperCase();
          region.beltCounts[beltUpper] =
            (region.beltCounts[beltUpper] || 0) + 1;

          // Checar se é graduado
          const category = getBeltCategory(beltUpper);
          if (GRADUATED_CATEGORIES.has(category)) {
            region.graduatedCount += 1;
          }
        }
      });
    }

    const eventCollections = ["ongoing_events", "finished_events"];

    for (const collectionName of eventCollections) {
      const eventsSnap = await db.collection(collectionName).get();

      for (const eventDoc of eventsSnap.docs) {
        const eventData = eventDoc.data();
        const eventState = eventData.state || "";
        const regionKey = STATE_TO_REGION[eventState] || "sul";
        const region = regionStore[regionKey];

        region.eventsCount += 1;

        // Buscar subcoleção de inscrições do evento
        const subsSnap = await eventDoc.ref.collection("subscriptions").get();

        subsSnap.forEach((subDoc) => {
          const subData = subDoc.data();
          region.subscriptionsCount += 1;

          const totalValue = Number(subData.totalValue || 0);
          region.totalRevenue += totalValue;

          // Distribuição por método de pagamento
          const method = subData.paymentMethod || "UNKNOWN";
          region.paymentMethods[method] =
            (region.paymentMethods[method] || 0) + 1;
        });
      }
    }

    // 4. Salvar Métricas na coleção regional_metrics
    const batch = db.batch();

    for (const [regionId, acc] of Object.entries(regionStore)) {
      const docRef = db.collection("regional_metrics").doc(regionId);

      const totalProfessors = acc.professorsSet.size;
      const totalActiveStudents = acc.activeStudentsSet.size;
      const totalClasses = acc.classesCount;
      const totalEvents = acc.eventsCount;
      const totalSubs = acc.subscriptionsCount;

      const metricsPayload = {
        regionId,
        regionName: acc.regionName,
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        totals: {
          locationsCount: acc.locationIds.size,
          classesCount: totalClasses,
          professorsCount: totalProfessors,
          activeStudentsCount: totalActiveStudents,
          graduatedMembersCount: acc.graduatedCount,
          eventsCount: totalEvents,
          subscriptionsCount: totalSubs,
          totalRevenue: Number(acc.totalRevenue.toFixed(2)),
        },
        averages: {
          studentsPerClass:
            totalClasses > 0 ?
              Number((totalActiveStudents / totalClasses).toFixed(2)) :
              0,
          classesPerProfessor:
            totalProfessors > 0 ?
              Number((totalClasses / totalProfessors).toFixed(2)) :
              0,
          subscriptionsPerEvent:
            totalEvents > 0 ? Number((totalSubs / totalEvents).toFixed(2)) : 0,
          ticketAverage:
            totalSubs > 0 ?
              Number((acc.totalRevenue / totalSubs).toFixed(2)) :
              0,
        },
        distributions: {
          beltDistribution: acc.beltCounts,
          paymentMethodDistribution: acc.paymentMethods,
        },
      };

      batch.set(docRef, metricsPayload, {merge: true});
    }

    await batch.commit();
    console.log("Métricas regionais geradas com sucesso para as 5 regiões!");
  },
);

/**
 * Identifica a categoria associada ao nome de uma corda.
 *
 * @param {string} beltName Nome da corda em maiúsculas.
 * @return {string} Categoria da corda ou "aluno" quando não reconhecida.
 */
function getBeltCategory(beltName: string): string {
  const beltMap: Record<string, string> = {
    "AZUL": "graduado",
    "AZUL VERDE": "graduado",
    "VERDE": "graduado",
    "VERDE ROXA": "graduado",
    "ROXA": "instrutor",
    "ROXA MARROM": "instrutor",
    "MARROM": "professor",
    "MARROM VERMELHA": "professor",
    "ROXA AMARELA": "instrutor baobá",
    "ROXA LARANJA": "instrutor baobá",
    "ROXA AZUL": "instrutor baobá",
    "MARROM AMARELA": "professor baobá",
    "MARROM LARANJA": "professor baobá",
    "MARROM AZUL": "professor baobá",
    "MARROM VERDE": "professor baobá",
    "MARROM BRANCA": "professor baobá",
    "VERMELHA": "mestrando",
    "VERMELHA BRANCA": "mestre",
    "BRANCA": "mestre",
  };

  return beltMap[beltName] || "aluno";
}
