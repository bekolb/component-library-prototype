export function onload(element, params) {
  function handler(e) {
    const link = e.target.closest('a');
    if (!link) return;
    e.preventDefault();
    element.dispatchEvent(new CustomEvent('html-link-click', { bubbles: true, detail: { href: link.href, text: link.textContent } }));
  }
  element.addEventListener('click', handler);
  element._htmlHandler = handler;
}
