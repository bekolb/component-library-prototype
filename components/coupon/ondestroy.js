export function ondestroy(element, params) {
  if (element._couponHandler) {
    element.removeEventListener('click', element._couponHandler);
    delete element._couponHandler;
  }
}
