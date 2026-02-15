export function ondestroy(element, params) {
  if (element._pubCompHandler) {
    element.removeEventListener('click', element._pubCompHandler);
    delete element._pubCompHandler;
  }
}
