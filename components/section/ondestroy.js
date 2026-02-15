export function ondestroy(element, params) {
  if (element._sectionHandler) {
    element.removeEventListener('click', element._sectionHandler);
    delete element._sectionHandler;
  }
}
