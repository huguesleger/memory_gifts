export type Recipient = { type: "user" | "child"; id: string };

export type GiftAccess = {
  kind: "idea" | "wish";
  authorId: string;
  recipient: Recipient;
  visibility: "groups" | "private";
  groupIds: string[];
  invitedIds: string[];
};

const unique = (ids: string[]): string[] => [...new Set(ids)].sort();

export const computeGiftReaderIds = (
  gift: GiftAccess,
  membersByGroup: Map<string, string[]>,
  authorCoMembers: Set<string>,
): string[] => {
  const candidates =
    gift.visibility === "groups"
      ? gift.groupIds.flatMap((id) => membersByGroup.get(id) ?? [])
      : [
        gift.authorId,
        ...gift.invitedIds.filter((id) => authorCoMembers.has(id)),
      ];
  const withAuthor = [...candidates, gift.authorId];
  return unique(
    gift.kind === "idea"
      ? withAuthor.filter((id) => id !== gift.recipient.id)
      : withAuthor,
  );
};

export const computeReservationReaderIds = (
  giftReaderIds: string[],
  recipient: Recipient,
): string[] => giftReaderIds.filter((id) => id !== recipient.id);
