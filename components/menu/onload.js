export function onload(element, params) {
  function handler(e) {
    const menuItem = e.target.closest('li, .pxp-button, .menu-content');
    if (!menuItem) return;
    const backdrop = e.target.closest('.side-menu-backdrop');
    if (backdrop) {
      element.querySelectorAll('.menu').forEach(m => m.classList.remove('expanded'));
      return;
    }
    const li = e.target.closest('li');
    if (li) {
      const hasChildren = li.getAttribute('child-items') === 'true' || li.querySelector('.menu-item-children');
      if (hasChildren) {
        li.classList.toggle('expanded');
      } else {
        element.querySelectorAll('li.active').forEach(el => el.classList.remove('active'));
        li.classList.add('active');
      }
    }
  }
  element.addEventListener('click', handler);
  element._menuHandler = handler;
}
