export function onload(element, params) {
  const input = element.querySelector('input');
  if (!input) return;

  function onInput() {
    const query = input.value.toLowerCase();
    element.querySelectorAll('.search-field-suggestion, .search-field__suggestion').forEach(item => {
      const text = item.textContent.toLowerCase();
      item.style.display = query && text.includes(query) ? '' : query ? 'none' : '';
    });
  }

  function onClick(e) {
    const suggestion = e.target.closest('.search-field-suggestion, .search-field__suggestion');
    if (suggestion) {
      input.value = suggestion.textContent.trim();
      element.querySelectorAll('.search-field-suggestion, .search-field__suggestion').forEach(item => {
        item.style.display = 'none';
      });
    }
    const resetBtn = e.target.closest('.reset-btn');
    if (resetBtn) {
      input.value = '';
      element.querySelectorAll('.search-field-suggestion, .search-field__suggestion').forEach(item => {
        item.style.display = '';
      });
    }
  }

  input.addEventListener('input', onInput);
  element.addEventListener('click', onClick);
  element._searchFieldHandlers = { onInput, onClick, input };
}
