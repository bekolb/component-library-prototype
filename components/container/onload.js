export function onload(element, params) {
  console.log('Container component loaded:', params.element || 'div', params.id ? `#${params.id}` : '');
}
