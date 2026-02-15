export function onload(element, params) {
  function handler(e) {
    const input = e.target.closest('input');
    if (!input) return;
    const query = input.value.toLowerCase();
    element.querySelectorAll('.product-item, .pxp-issue, [class*="product"] > div:not(:first-child)').forEach(item => {
      if (item.contains(input)) return;
      const text = item.textContent.toLowerCase();
      item.style.display = !query || text.includes(query) ? '' : 'none';
    });
  }
  element.addEventListener('input', handler);
  element._productHandler = handler;
}
