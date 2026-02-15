export function ondestroy(element, params) {
  if (element._buttonHandler) {
    element.removeEventListener('click', element._buttonHandler);
    delete element._buttonHandler;
  }
}
