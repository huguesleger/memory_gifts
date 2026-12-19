import { onDocumentWritten } from "firebase-functions/v2/firestore";
import { db } from "./config.js";
import { asStringList } from "./helpers.js";
import { releasedMessage, reservedMessage } from "./messages.js";
import { displayName, notify } from "./notify.js";

type Change = "reserved" | "released" | "none";

const changeOf = (before: unknown, after: unknown): Change =>
  before === undefined && after === "reserved"
    ? "reserved"
    : before === "reserved" && after === undefined
      ? "released"
      : "none";

export const onReservationWrite = onDocumentWritten(
  "reservations/{giftId}",
  async (event) => {
    const giftId = event.params.giftId;
    const before = event.data?.before;
    const after = event.data?.after;
    const beforeStatus = before?.exists ? before.get("status") : undefined;
    const afterStatus = after?.exists ? after.get("status") : undefined;
    if (afterStatus === "given" && beforeStatus !== "given") {
      await db.collection("gifts").doc(giftId).update({ archived: true });
    }
    const change = changeOf(beforeStatus, afterStatus);
    const source = change === "reserved" ? after : before;
    if (change === "none" || !source) return;
    const gift = await db.collection("gifts").doc(giftId).get();
    if (!gift.exists || gift.get("archived") === true) return;
    const actorId = String(source.get("reservedBy"));
    const recipient = gift.get("recipient") as { type: "user" | "child"; id: string };
    const [actor, recipientName] = await Promise.all([
      displayName("user", actorId),
      displayName(recipient.type, recipient.id),
    ]);
    const title = String(gift.get("title") ?? "");
    await notify(
      asStringList(source.get("readerIds"))
        .filter((id) => id !== actorId && id !== recipient.id),
      {
        kind: change,
        message: change === "reserved"
          ? reservedMessage(actor, title, recipientName)
          : releasedMessage(actor, title, recipientName),
        target: { type: "gift", id: giftId },
      },
      "reservations",
    );
  },
);
