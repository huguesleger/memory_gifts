export type Message = { title: string; body: string };

export const ideasLabel = (count: number): string =>
  count === 0
    ? "Aucune idée pour l'instant"
    : count === 1
      ? "1 idée disponible"
      : `${count} idées disponibles`;

export const reservedMessage = (
  actor: string,
  gift: string,
  recipient: string,
): Message => ({
  title: `${actor} a réservé un cadeau`,
  body: `${gift} pour ${recipient}`,
});

export const releasedMessage = (
  actor: string,
  gift: string,
  recipient: string,
): Message => ({
  title: `${actor} ne prend plus « ${gift} »`,
  body: `De nouveau disponible pour ${recipient}`,
});

export const unboughtMessage = (
  gift: string,
  recipient: string,
  days: number,
): Message => ({
  title: `Pense à acheter « ${gift} »`,
  body: `Réservé il y a ${days} jours pour ${recipient}`,
});

export const birthdayMessage = (
  person: string,
  days: number,
  ideas: number,
): Message => ({
  title: `Anniversaire de ${person} dans ${days} jours`,
  body: ideasLabel(ideas),
});

export const christmasMessage = (
  days: number,
  ideas: number,
  group: string,
): Message => ({
  title: `Noël dans ${days} jours`,
  body: `${ideasLabel(ideas)} dans ${group}`,
});

export const memberJoinedMessage = (member: string, group: string): Message => ({
  title: `${member} a rejoint ${group}`,
  body: "Va voir ses envies",
});
