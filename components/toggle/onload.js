export function onload(element, params) {
  function handler(e) {
    const entry = e.target.closest('.toggle-entry');
    if (!entry) return;
    element.querySelectorAll('.toggle-entry').forEach(el => el.classList.remove('selected'));
    entry.classList.add('selected');
  }
  element.addEventListener('click', handler);
  element._toggleHandler = handler;
}
