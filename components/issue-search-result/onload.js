export function onload(element, params) {
  function handler(e) {
    const resultItem = e.target.closest('[class*="issue-search-result__"]');
    if (!resultItem) {
      element.dispatchEvent(new CustomEvent('result-click', { bubbles: true, detail: { params } }));
      return;
    }
    element.dispatchEvent(new CustomEvent('result-click', { bubbles: true, detail: { field: resultItem.className, text: resultItem.textContent, params } }));
  }
  element.addEventListener('click', handler);
  element._issueSearchHandler = handler;
}
