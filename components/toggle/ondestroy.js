export function ondestroy(element, params) {
  if (element._toggleHandler) {
    element.removeEventListener('click', element._toggleHandler);
    delete element._toggleHandler;
  }
}
