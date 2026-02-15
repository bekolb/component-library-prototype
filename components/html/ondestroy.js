export function ondestroy(element, params) {
  if (element._htmlHandler) {
    element.removeEventListener('click', element._htmlHandler);
    delete element._htmlHandler;
  }
}
