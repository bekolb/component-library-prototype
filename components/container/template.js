import { html, unsafeStatic } from 'lit-html/static.js';
import { unsafeHTML } from 'lit-html/directives/unsafe-html.js';
import { ifDefined } from 'lit-html/directives/if-defined.js';

export function containerTemplate(data) {
  const element = data.element || 'div';
  const className = `container ${data.className || ''}`;
  const id = data.id;
  const children = data.children || [];
  
  const tag = unsafeStatic(element);
  
  return html`
    <${tag} class="${className}" id="${ifDefined(id)}">
      ${children.map((child) => unsafeHTML(child))}
    </${tag}>
  `;
}
