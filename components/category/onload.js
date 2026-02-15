export function onload(element, params) {
  function handler(e) {
    const title = e.target.closest('.category-title');
    const item = e.target.closest('.category-property, .category-issues, [class*="category"]');
    const target = title || item;
    if (!target) return;
    const parent = title ? title.parentElement : target;
    if (parent) parent.classList.toggle('expanded');
  }
  element.addEventListener('click', handler);
  element._categoryHandler = handler;
}
