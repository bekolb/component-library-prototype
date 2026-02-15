export function onload(element, params) {
  function handler(e) {
    const entry = e.target.closest('.tab-navigation-entry');
    if (!entry) return;
    element.querySelectorAll('.tab-navigation-entry').forEach(el => el.classList.remove('active'));
    entry.classList.add('active');
  }
  element.addEventListener('click', handler);
  element._tabNavHandler = handler;
}
