import * as admin from "firebase-admin";
import {FieldValue} from "firebase-admin/firestore";
import * as functions from "firebase-functions/v1";

const db = admin.firestore();

export const approveUserDataChangeRequest = functions.https.onCall(
  async (requestId: string, context) => {
    if (!context.auth) {
      throw new functions.https.HttpsError(
        "unauthenticated",
        "Apenas usuários autenticados podem aprovar membros.",
      );
    }

    try {
      const batch = db.batch();

      const requestReference = db.collection("change_requests").doc(requestId);

      const requestDocument = await requestReference.get();

      const data = requestDocument.data();

      if (!requestDocument.exists || !data) {
        throw new functions.https.HttpsError(
          "not-found",
          "Solicitação não encontrada",
        );
      }

      const userId = data.userId;
      const newBelt = data.newBelt;
      const newNickname = data.newNickname;
      const userReference = await db.collection("users").doc(userId);

      batch.update(userReference, {
        belt: newBelt,
        nickname: newNickname,
      });

      batch.update(requestReference, {
        status: "approved",
        decisionDate: FieldValue.serverTimestamp(),
      });

      await batch.commit();

      return {success: true};
    } catch (error) {
      console.error("Erro ao realizar o batch commit:", error);
      throw new functions.https.HttpsError(
        "aborted",
        `Erro ao processar solicitação: ${error}`,
      );
    }
  },
);
