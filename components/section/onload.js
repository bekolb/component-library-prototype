export function onload(element, params) {
  function handler(e) {
    element.dispatchEvent(new CustomEvent('section-tap', { bubbles: true, detail: { params } }));
  }
  element.addEventListener('click', handler);
  element._sectionHandler = handler;
}
