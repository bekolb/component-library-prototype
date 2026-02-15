export function onload(element, params) {
  function handler(e) {
    const target = e.target.closest('a, button');
    if (!target) return;
    element.classList.add('processing');
    setTimeout(() => element.classList.remove('processing'), 300);
    element.dispatchEvent(new CustomEvent('button-tap', { bubbles: true, detail: { params } }));
  }
  element.addEventListener('click', handler);
  element._buttonHandler = handler;
}
