import { onDocumentWritten } from "firebase-functions/v2/firestore";
import { db } from "./config.js";

export const onReservationWrite = onDocumentWritten(
  "reservations/{giftId}",
  async (event) => {
    const before = event.data?.before.get("status");
    const after = event.data?.after.get("status");
    if (after === "given" && before !== "given") {
      await db.collection("gifts").doc(event.params.giftId)
        .update({ archived: true });
    }
  },
);
