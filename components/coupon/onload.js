export function onload(element, params) {
  function handler(e) {
    const target = e.target.closest('button, .action-button, [class*="apply"], [class*="delete"], [class*="coupon"]');
    if (!target) return;
    const classes = target.className || '';
    if (classes.includes('apply') || classes.includes('submit')) {
      element.dispatchEvent(new CustomEvent('coupon-apply', { bubbles: true, detail: { params } }));
    } else if (classes.includes('delete') || classes.includes('remove')) {
      element.dispatchEvent(new CustomEvent('coupon-delete', { bubbles: true, detail: { params } }));
    }
  }
  element.addEventListener('click', handler);
  element._couponHandler = handler;
}
