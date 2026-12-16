import * as admin from "firebase-admin";
import * as functions from "firebase-functions/v1";

const db = admin.firestore();

export const updateEventTicketAvailability = functions.firestore
  .document("ongoing_events/{eventId}/subscriptions/{subscriptionId}")
  .onCreate(async (snapshot, context) => {
    const {eventId} = context.params;

    const eventRef = db.collection("ongoing_events").doc(eventId);

    try {
      console.log(`Nova inscrição para o evento: ${eventId}`);

      // Atualização atômica para evitar Race Conditions
      await eventRef.update({
        ticketsAcquired: admin.firestore.FieldValue.increment(1),
      });

      console.log(`Ingressos atualizado com sucesso para o evento ${eventId}`);
    } catch (error: any) {
      if (error.code === 5 || error.message?.includes("NOT_FOUND")) {
        console.warn(
          `Documento do evento ${eventId} não encontrado para update.`,
        );
      } else {
        console.error("Erro ao atualizar contagem de ingressos:", error);
      }
    }

    return null;
  });
