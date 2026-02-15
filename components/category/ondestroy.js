export function ondestroy(element, params) {
  if (element._categoryHandler) {
    element.removeEventListener('click', element._categoryHandler);
    delete element._categoryHandler;
  }
}
