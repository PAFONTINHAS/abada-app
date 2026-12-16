import * as admin from "firebase-admin";
import * as functions from "firebase-functions/v1";

const db = admin.firestore();

export const getClassMembersData = functions.https.onCall(
  async (classId: string, context) => {
    if (!context.auth) {
      throw new functions.https.HttpsError(
        "unauthenticated",
        "Apenas usuários autenticados podem aprovar membros.",
      );
    }

    try {
      const requesterId = context.auth.uid;

      const classReference = db.collection("classes").doc(classId);
      const membersReference = db
        .collection("classes")
        .doc(classId)
        .collection("students");

      const [classDocument, membersQuery] = await Promise.all([
        classReference.get(),
        membersReference.get(),
      ]);

      const classData = classDocument.data();
      const membersDocs = membersQuery.docs;

      if (!classDocument.exists || !classData) {
        throw new functions.https.HttpsError(
          "not-found",
          "Turma não encontrada.",
        );
      }

      if (membersDocs.length === 0) {
        return {members: []};
      }

      const isClassProfessor = requesterId === classData.professor.professorId;

      const members = membersDocs.map((doc) => {
        const memberData = doc.data();

        if (isClassProfessor || doc.id === requesterId) {
          return {
            id: doc.id,
            ...memberData,
          };
        }

        if (!memberData.displaySensitiveData) {
          return {
            id: doc.id,
            name: null,
            nickname: null,
            belt: memberData.belt,
            displaySensitiveData: false,
          };
        }

        return {
          id: doc.id,
          ...memberData,
        };
      });

      return {members};
    } catch (error) {
      console.error("Erro ao realizar o batch commit:", error);
      throw new functions.https.HttpsError(
        "aborted",
        `Erro ao processar solicitação: ${error}`,
      );
    }
  },
);
