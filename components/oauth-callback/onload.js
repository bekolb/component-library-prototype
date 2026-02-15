export function onload(element, params) {
  element.dispatchEvent(new CustomEvent('oauth-complete', { bubbles: true, detail: { params } }));
}
