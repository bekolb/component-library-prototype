export function ondestroy(element, params) {
  if (element._menuHandler) {
    element.removeEventListener('click', element._menuHandler);
    delete element._menuHandler;
  }
}
