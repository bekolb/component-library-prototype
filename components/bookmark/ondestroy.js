export function ondestroy(element, params) {
  if (element._bookmarkHandler) {
    element.removeEventListener('click', element._bookmarkHandler);
    delete element._bookmarkHandler;
  }
}
