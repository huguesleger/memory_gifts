const String pageMetaScript = r'''
(() => {
  if (document.readyState !== 'complete') return null;
  const meta = (key) => {
    const tag = document.querySelector(
      `meta[property="${key}"],meta[name="${key}"],meta[itemprop="${key}"]`);
    return tag && tag.content ? tag.content.trim() : null;
  };
  const first = (value) => Array.isArray(value) ? value[0] : value;
  const nodes = (value) => Array.isArray(value)
    ? value.flatMap(nodes)
    : value && typeof value === 'object'
      ? [value, ...nodes(value['@graph'] || [])]
      : [];
  const product = [...document.querySelectorAll('script[type="application/ld+json"]')]
    .flatMap((script) => { try { return nodes(JSON.parse(script.textContent)); } catch (_) { return []; } })
    .find((node) => [].concat(node['@type']).includes('Product')) || {};
  const offer = first(product.offers) || {};
  const productImage = first(product.image);
  const largestImage = [...document.images]
    .filter((img) => img.currentSrc && img.currentSrc.startsWith('http') && !/\.svg(\?|$)/i.test(img.currentSrc))
    .filter((img) => img.naturalWidth >= 200 && img.naturalHeight >= 200)
    .sort((a, b) => b.naturalWidth * b.naturalHeight - a.naturalWidth * a.naturalHeight)[0];
  const image = meta('og:image:secure_url') || meta('og:image') || meta('twitter:image') ||
    (productImage && (productImage.url || productImage)) ||
    (largestImage && largestImage.currentSrc);
  const price = meta('product:price:amount') || meta('og:price:amount') ||
    offer.price || offer.lowPrice || meta('price');
  return JSON.stringify({
    title: meta('og:title') || meta('twitter:title') || product.name || document.title,
    image: image ? new URL(image, location.href).href : null,
    price: price ? String(price) : null,
  });
})()
''';
