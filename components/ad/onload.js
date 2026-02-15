export function onload(element, params) {
  function handler(e) {
    e.preventDefault();
    element.dispatchEvent(new CustomEvent('ad-click', { bubbles: true, detail: { adId: params?.adId, params } }));
    if (params?.url) {
      window.open(params.url, '_blank');
    }
  }
  element.addEventListener('click', handler);
  element._adHandler = handler;
}
