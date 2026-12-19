import { lookup } from "node:dns/promises";
import { logger } from "firebase-functions";
import { onCall } from "firebase-functions/v2/https";
import { asString, fail, requireUid } from "./helpers.js";
import { isPrivateAddress, parsePreview } from "./link_parser.js";

const MAX_REDIRECTS = 5;
const PAGE_TIMEOUT_MS = 6000;
const IMAGE_TIMEOUT_MS = 4000;
const MAX_HTML_BYTES = 1_500_000;
const MAX_IMAGE_BYTES = 3 * 1024 * 1024;
const USER_AGENT =
  "Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 (KHTML, like Gecko) " +
  "Chrome/131.0 Mobile Safari/537.36 MemoryGiftsPreview/1.0";

const safeUrl = async (raw: string): Promise<URL> => {
  const url = new URL(raw);
  if (url.protocol !== "http:" && url.protocol !== "https:") fail("Lien invalide.");
  if (url.username || url.password) fail("Lien invalide.");
  const addresses = await lookup(url.hostname, { all: true });
  if (addresses.length === 0 || addresses.some((a) => isPrivateAddress(a.address))) {
    fail("Lien invalide.");
  }
  return url;
};

const fetchSafely = async (
  raw: string,
  timeoutMs: number,
  accept: string,
): Promise<{ response: Response; finalUrl: string }> => {
  let current = raw;
  for (let hop = 0; hop <= MAX_REDIRECTS; hop++) {
    const url = await safeUrl(current);
    const response = await fetch(url, {
      redirect: "manual",
      signal: AbortSignal.timeout(timeoutMs),
      headers: {
        "user-agent": USER_AGENT,
        accept,
        "accept-language": "fr-FR,fr;q=0.9,en;q=0.5",
      },
    });
    const location = response.headers.get("location");
    if (response.status >= 300 && response.status < 400 && location) {
      await response.body?.cancel();
      current = new URL(location, url).toString();
      continue;
    }
    return { response, finalUrl: url.toString() };
  }
  return fail("Trop de redirections.");
};

const readLimited = async (response: Response, limit: number): Promise<Buffer | null> => {
  const reader = response.body?.getReader();
  if (!reader) return null;
  const chunks: Uint8Array[] = [];
  let size = 0;
  for (;;) {
    const { done, value } = await reader.read();
    if (done) break;
    size += value.byteLength;
    if (size > limit) {
      await reader.cancel();
      return null;
    }
    chunks.push(value);
  }
  return Buffer.concat(chunks);
};

const readHtml = async (response: Response): Promise<string> => {
  const reader = response.body?.getReader();
  if (!reader) return "";
  const chunks: Uint8Array[] = [];
  let size = 0;
  while (size < MAX_HTML_BYTES) {
    const { done, value } = await reader.read();
    if (done) break;
    size += value.byteLength;
    chunks.push(value);
  }
  await reader.cancel().catch(() => undefined);
  return new TextDecoder("utf-8").decode(Buffer.concat(chunks));
};

const downloadImage = async (imageUrl: string): Promise<string | null> => {
  try {
    const { response } = await fetchSafely(imageUrl, IMAGE_TIMEOUT_MS, "image/*");
    const type = response.headers.get("content-type") ?? "";
    if (!response.ok || !type.startsWith("image/") || type.includes("svg")) {
      await response.body?.cancel();
      return null;
    }
    const bytes = await readLimited(response, MAX_IMAGE_BYTES);
    return bytes ? bytes.toString("base64") : null;
  } catch (error) {
    logger.info("image indisponible", { error: String(error) });
    return null;
  }
};

export const previewLink = onCall({ timeoutSeconds: 20, memory: "256MiB" }, async (request) => {
  requireUid(request);
  const url = asString(request.data?.url, "lien");
  try {
    const { response, finalUrl } = await fetchSafely(
      url,
      PAGE_TIMEOUT_MS,
      "text/html,application/xhtml+xml",
    );
    const type = response.headers.get("content-type") ?? "";
    if (!response.ok || !type.includes("html")) {
      await response.body?.cancel();
      return { url: finalUrl, title: null, price: null, image: null };
    }
    const preview = parsePreview(await readHtml(response), finalUrl);
    return {
      url: finalUrl,
      title: preview.title,
      price: preview.price,
      image: preview.imageUrl ? await downloadImage(preview.imageUrl) : null,
    };
  } catch (error) {
    logger.info("aperçu indisponible", { error: String(error) });
    return { url, title: null, price: null, image: null };
  }
});
