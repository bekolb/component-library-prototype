export function ondestroy(element, params) {
  if (element._issueHandler) {
    element.removeEventListener('click', element._issueHandler);
    delete element._issueHandler;
  }
}
