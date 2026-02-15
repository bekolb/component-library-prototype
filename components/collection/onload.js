export function onload(element, params) {
  function handler(e) {
    const input = e.target.closest('input');
    if (!input) return;
    const query = input.value.toLowerCase();
    element.querySelectorAll('.collection-item, .pxp-issue, [class*="collection"] > div').forEach(item => {
      if (item === input.parentElement) return;
      const text = item.textContent.toLowerCase();
      item.style.display = !query || text.includes(query) ? '' : 'none';
    });
  }
  element.addEventListener('input', handler);
  element._collectionHandler = handler;
}
