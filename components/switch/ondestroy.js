export function ondestroy(element, params) {
  if (element._switchHandler) {
    element.removeEventListener('change', element._switchHandler);
    delete element._switchHandler;
  }
}
