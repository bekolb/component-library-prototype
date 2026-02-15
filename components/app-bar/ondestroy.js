export function ondestroy(element, params) {
  if (element._appBarHandler) {
    element.removeEventListener('click', element._appBarHandler);
    delete element._appBarHandler;
  }
}
