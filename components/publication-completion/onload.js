export function onload(element, params) {
  function handler(e) {
    const purchaseBtn = e.target.closest('.button-purchase');
    if (purchaseBtn) {
      element.dispatchEvent(new CustomEvent('publication-purchase', { bubbles: true, detail: { params } }));
      return;
    }
    const subscribeBtn = e.target.closest('.button-subscribe');
    if (subscribeBtn) {
      element.dispatchEvent(new CustomEvent('publication-subscribe', { bubbles: true, detail: { params } }));
    }
  }
  element.addEventListener('click', handler);
  element._pubCompHandler = handler;
}
