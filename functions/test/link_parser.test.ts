import { describe, expect, it } from "vitest";
import { isPrivateAddress, parsePreview, parsePrice } from "../src/link_parser.js";

describe("aperçu d'une page", () => {
  it("lit les balises Open Graph", () => {
    const html = `<html><head>
      <meta property="og:title" content="Liseuse 6 pouces, noire &amp; légère">
      <meta content="/img/liseuse.jpg" property="og:image">
      <meta property="product:price:amount" content="149.99">
      <title>Ignoré</title></head></html>`;
    expect(parsePreview(html, "https://www.fnac.com/a/123")).toEqual({
      title: "Liseuse 6 pouces, noire & légère",
      imageUrl: "https://www.fnac.com/img/liseuse.jpg",
      price: 149.99,
    });
  });

  it("se rabat sur le titre de la page et le prix JSON-LD", () => {
    const html = `<title> Lego Duplo
      ferme </title><script type="application/ld+json">
      {"@type":"Product","offers":{"price":"39,90","priceCurrency":"EUR"}}</script>`;
    expect(parsePreview(html, "https://exemple.fr")).toEqual({
      title: "Lego Duplo ferme",
      imageUrl: null,
      price: 39.9,
    });
  });

  it("ignore une image qui n'est pas http", () => {
    const html = `<meta property="og:image" content="javascript:alert(1)">`;
    expect(parsePreview(html, "https://exemple.fr").imageUrl).toBeNull();
  });

  it("comprend les prix français et anglais", () => {
    expect(["149,99 €", "1.299,00", "1,299.00", "12", "0", "abc"].map(parsePrice))
      .toEqual([149.99, 1299, 1299, 12, null, null]);
  });
});

describe("adresses interdites", () => {
  it("refuse le réseau local et les métadonnées du serveur", () => {
    expect(["127.0.0.1", "10.2.3.4", "192.168.1.10", "169.254.169.254",
      "172.20.0.1", "::1", "fd00::1", "::ffff:127.0.0.1"].every(isPrivateAddress)).toBe(true);
  });

  it("accepte les adresses publiques", () => {
    expect(["52.95.120.1", "2a00:1450:4007::64", "172.32.0.1"].some(isPrivateAddress))
      .toBe(false);
  });
});
