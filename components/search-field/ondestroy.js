export function ondestroy(element, params) {
  if (element._searchFieldHandlers) {
    const { onInput, onClick, input } = element._searchFieldHandlers;
    if (input) input.removeEventListener('input', onInput);
    element.removeEventListener('click', onClick);
    delete element._searchFieldHandlers;
  }
}
