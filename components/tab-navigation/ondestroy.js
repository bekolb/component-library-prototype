export function ondestroy(element, params) {
  if (element._tabNavHandler) {
    element.removeEventListener('click', element._tabNavHandler);
    delete element._tabNavHandler;
  }
}
