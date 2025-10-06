import { html } from 'lit-html';

export function labelTemplate(data) {
  if (data.htmlFor) {
    return html`<label for="${data.htmlFor}" class="label ${data.className || ''}">${data.text}</label>`;
  } else {
    return html`<span class="label ${data.className || ''}">${data.text}</span>`;
  }
}
