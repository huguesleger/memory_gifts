import { describe, expect, it } from "vitest";
import {
  daysUntil,
  isReminderDay,
  occasionPassed,
  parisDay,
} from "../src/calendar.js";
import { birthdayMessage, christmasMessage, ideasLabel } from "../src/messages.js";

const day = (year: number, month: number, d: number) => ({ year, month, day: d });

describe("calendrier", () => {
  it("compte les jours jusqu'au prochain anniversaire", () => {
    expect(daysUntil(12, 22, day(2026, 12, 15))).toBe(7);
    expect(daysUntil(12, 15, day(2026, 12, 15))).toBe(0);
    expect(daysUntil(1, 14, day(2026, 12, 15))).toBe(30);
  });

  it("fête un 29 février le 28 les années non bissextiles", () => {
    expect(daysUntil(2, 29, day(2027, 2, 21))).toBe(7);
  });

  it("rappelle à 30 et 7 jours seulement", () => {
    expect([30, 7, 0, 8].map(isReminderDay)).toEqual([true, true, false, false]);
  });

  it("lit la date à Paris", () => {
    expect(parisDay(new Date("2026-12-24T23:30:00Z"))).toEqual(day(2026, 12, 25));
  });

  it("passe en offert le lendemain de l'occasion", () => {
    const christmas = { month: 12, day: 25 };
    expect(occasionPassed(christmas, day(2026, 12, 1), day(2026, 12, 25))).toBe(false);
    expect(occasionPassed(christmas, day(2026, 12, 1), day(2026, 12, 26))).toBe(true);
    expect(occasionPassed(christmas, day(2026, 12, 27), day(2027, 1, 2))).toBe(false);
    expect(occasionPassed(null, day(2026, 1, 1), day(2027, 1, 1))).toBe(false);
  });
});

describe("textes", () => {
  it("accorde le nombre d'idées", () => {
    expect([0, 1, 4].map(ideasLabel)).toEqual([
      "Aucune idée pour l'instant",
      "1 idée disponible",
      "4 idées disponibles",
    ]);
  });

  it("formule les rappels comme la maquette", () => {
    expect(birthdayMessage("Ludmila", 7, 4)).toEqual({
      title: "Anniversaire de Ludmila dans 7 jours",
      body: "4 idées disponibles",
    });
    expect(christmasMessage(30, 12, "Famille Martin").body)
      .toBe("12 idées disponibles dans Famille Martin");
  });
});
