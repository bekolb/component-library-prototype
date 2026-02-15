export function onload(element, params) {
  function handler(e) {
    const link = e.target.closest('a');
    if (link) return;
    e.preventDefault();
    element.dispatchEvent(new CustomEvent('issue-click', { bubbles: true, detail: { issue: params?.issue, params } }));
  }
  element.addEventListener('click', handler);
  element._issueHandler = handler;
}
