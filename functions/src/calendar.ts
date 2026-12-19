export type Day = { year: number; month: number; day: number };

const DAY_MS = 24 * 60 * 60 * 1000;

export const REMINDER_DAYS = [30, 7];
export const UNBOUGHT_DAYS = 45;

const utc = (d: Day): number => Date.UTC(d.year, d.month - 1, d.day);

const isLeap = (year: number): boolean =>
  (year % 4 === 0 && year % 100 !== 0) || year % 400 === 0;

const occurrence = (year: number, month: number, day: number): Day =>
  month === 2 && day === 29 && !isLeap(year)
    ? { year, month: 2, day: 28 }
    : { year, month, day };

export const parisDay = (date: Date): Day => {
  const parts = new Intl.DateTimeFormat("en-CA", {
    timeZone: "Europe/Paris",
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
  }).formatToParts(date);
  const value = (type: string) =>
    Number(parts.find((part) => part.type === type)?.value);
  return { year: value("year"), month: value("month"), day: value("day") };
};

export const daysBetween = (from: Day, to: Day): number =>
  Math.round((utc(to) - utc(from)) / DAY_MS);

export const nextOccurrence = (month: number, day: number, from: Day): Day => {
  const thisYear = occurrence(from.year, month, day);
  return daysBetween(from, thisYear) >= 0
    ? thisYear
    : occurrence(from.year + 1, month, day);
};

export const daysUntil = (month: number, day: number, today: Day): number =>
  daysBetween(today, nextOccurrence(month, day, today));

export const isReminderDay = (days: number): boolean =>
  REMINDER_DAYS.includes(days);

export const occasionPassed = (
  occasion: { month: number; day: number } | null,
  boughtOn: Day,
  today: Day,
): boolean =>
  occasion !== null &&
  daysBetween(nextOccurrence(occasion.month, occasion.day, boughtOn), today) > 0;
