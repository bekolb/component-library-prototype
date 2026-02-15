export function onload(element, params) {
  function handler(e) {
    const checkbox = e.target.closest('input[type="checkbox"]');
    if (!checkbox) return;
    element.dispatchEvent(new CustomEvent('switch-change', { bubbles: true, detail: { checked: checkbox.checked } }));
  }
  element.addEventListener('change', handler);
  element._switchHandler = handler;
}
