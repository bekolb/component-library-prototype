export function ondestroy(element, params) {
  if (element._issueSearchHandler) {
    element.removeEventListener('click', element._issueSearchHandler);
    delete element._issueSearchHandler;
  }
}
