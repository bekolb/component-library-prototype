export function onload(element, params) {
  function handler(e) {
    element.classList.toggle('bookmarked');
    element.dispatchEvent(new CustomEvent('bookmark-toggle', { bubbles: true, detail: { bookmarked: element.classList.contains('bookmarked'), params } }));
  }
  element.addEventListener('click', handler);
  element._bookmarkHandler = handler;
}
