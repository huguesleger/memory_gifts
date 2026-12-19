export type ParsedPreview = {
  title: string | null;
  imageUrl: string | null;
  price: number | null;
};

const ENTITIES: Record<string, string> = {
  amp: "&",
  quot: "\"",
  apos: "'",
  lt: "<",
  gt: ">",
  nbsp: " ",
  euro: "€",
};

export const decodeEntities = (text: string): string =>
  text.replace(/&(#x[0-9a-f]+|#\d+|[a-z]+);/gi, (match, code: string) =>
    code.startsWith("#x") || code.startsWith("#X")
      ? String.fromCodePoint(parseInt(code.slice(2), 16))
      : code.startsWith("#")
        ? String.fromCodePoint(parseInt(code.slice(1), 10))
        : ENTITIES[code.toLowerCase()] ?? match);

const attributes = (tag: string): Record<string, string> =>
  Object.fromEntries(
    [...tag.matchAll(/([a-z:_-]+)\s*=\s*("([^"]*)"|'([^']*)'|([^\s>]+))/gi)]
      .map((m) => [m[1].toLowerCase(), decodeEntities(m[3] ?? m[4] ?? m[5] ?? "")]));

const metaTags = (html: string): Record<string, string>[] =>
  [...html.matchAll(/<meta\b[^>]*>/gi)].map((m) => attributes(m[0]));

const clean = (value: string | undefined | null): string | null => {
  const text = value?.replace(/\s+/g, " ").trim() ?? "";
  return text.length > 0 ? text : null;
};

export const parsePrice = (value: unknown): number | null => {
  const raw = typeof value === "number" ? String(value) : typeof value === "string" ? value : "";
  const compact = raw.replace(/[^\d.,]/g, "");
  const normalized = /,\d{1,2}$/.test(compact)
    ? compact.replace(/\./g, "").replace(",", ".")
    : compact.replace(/,/g, "");
  const price = Number.parseFloat(normalized);
  return Number.isFinite(price) && price > 0 && price < 1_000_000
    ? Math.round(price * 100) / 100
    : null;
};

const jsonLdPrice = (html: string): number | null => {
  const blocks = [...html.matchAll(
    /<script[^>]*type\s*=\s*["']application\/ld\+json["'][^>]*>([\s\S]*?)<\/script>/gi)];
  for (const block of blocks) {
    const match = block[1].match(/"(?:price|lowPrice)"\s*:\s*"?([\d.,]+)"?/);
    const price = match ? parsePrice(match[1]) : null;
    if (price !== null) return price;
  }
  return null;
};

const absolute = (url: string | null, base: string): string | null => {
  if (!url) return null;
  try {
    const resolved = new URL(url, base);
    return resolved.protocol === "http:" || resolved.protocol === "https:"
      ? resolved.toString()
      : null;
  } catch {
    return null;
  }
};

export const parsePreview = (html: string, baseUrl: string): ParsedPreview => {
  const metas = metaTags(html);
  const meta = (...keys: string[]): string | null => {
    for (const key of keys) {
      const found = metas.find((m) =>
        (m.property ?? m.name ?? m.itemprop ?? "").toLowerCase() === key);
      const value = clean(found?.content);
      if (value) return value;
    }
    return null;
  };
  const titleTag = html.match(/<title[^>]*>([\s\S]*?)<\/title>/i);
  return {
    title: meta("og:title", "twitter:title") ?? clean(decodeEntities(titleTag?.[1] ?? "")),
    imageUrl: absolute(
      meta("og:image:secure_url", "og:image", "og:image:url", "twitter:image", "image"),
      baseUrl,
    ),
    price: parsePrice(meta("product:price:amount", "og:price:amount", "price")) ??
      jsonLdPrice(html),
  };
};

const ipv4ToInt = (ip: string): number =>
  ip.split(".").reduce((acc, part) => acc * 256 + Number(part), 0);

const PRIVATE_V4_RANGES: [number, number][] = [
  ["0.0.0.0", 8], ["10.0.0.0", 8], ["100.64.0.0", 10], ["127.0.0.0", 8],
  ["169.254.0.0", 16], ["172.16.0.0", 12], ["192.0.0.0", 24], ["192.168.0.0", 16],
  ["198.18.0.0", 15], ["224.0.0.0", 4], ["240.0.0.0", 4],
].map(([base, bits]) => [ipv4ToInt(base as string), bits as number]);

export const isPrivateAddress = (ip: string): boolean => {
  const v4 = ip.startsWith("::ffff:") ? ip.slice(7) : ip;
  if (/^\d+\.\d+\.\d+\.\d+$/.test(v4)) {
    const value = ipv4ToInt(v4);
    return PRIVATE_V4_RANGES.some(([base, bits]) => {
      const size = 2 ** (32 - bits);
      return value >= base && value < base + size;
    });
  }
  const lower = ip.toLowerCase();
  return lower === "::" || lower === "::1" ||
    lower.startsWith("fc") || lower.startsWith("fd") ||
    lower.startsWith("fe8") || lower.startsWith("fe9") ||
    lower.startsWith("fea") || lower.startsWith("feb") ||
    lower.startsWith("ff");
};
