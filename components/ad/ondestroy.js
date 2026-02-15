export function ondestroy(element, params) {
  if (element._adHandler) {
    element.removeEventListener('click', element._adHandler);
    delete element._adHandler;
  }
}
