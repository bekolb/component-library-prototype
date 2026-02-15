export function ondestroy(element, params) {
  if (element._loginHandlers) {
    const { clickHandler, submitHandler, form } = element._loginHandlers;
    element.removeEventListener('click', clickHandler);
    if (form) form.removeEventListener('submit', submitHandler);
    delete element._loginHandlers;
  }
}
