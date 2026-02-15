export function onload(element, params) {
  function handler(e) {
    const backBtn = e.target.closest('.icon-arrow-left, [aria-label="back"]');
    if (backBtn) {
      history.back();
      return;
    }
    const menuBtn = e.target.closest('.icon-menu, [aria-label="menu"]');
    if (menuBtn) {
      const sidebar = document.querySelector('.side-menu, .menu, [class*="sidebar"]');
      if (sidebar) sidebar.classList.toggle('visible');
      element.dispatchEvent(new CustomEvent('menu-toggle', { bubbles: true }));
      return;
    }
    const closeBtn = e.target.closest('.icon-close, [aria-label="close"]');
    if (closeBtn) {
      const sidebar = document.querySelector('.side-menu, .menu, [class*="sidebar"]');
      if (sidebar) sidebar.classList.remove('visible');
    }
  }
  element.addEventListener('click', handler);
  element._appBarHandler = handler;
}
