export function ondestroy(element, params) {
  if (element._productHandler) {
    element.removeEventListener('input', element._productHandler);
    delete element._productHandler;
  }
}
