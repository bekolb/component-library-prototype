export function ondestroy(element, params) {
  if (element._collectionHandler) {
    element.removeEventListener('input', element._collectionHandler);
    delete element._collectionHandler;
  }
}
