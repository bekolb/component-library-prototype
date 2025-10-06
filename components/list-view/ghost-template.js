import { html } from 'lit-html';

export function listViewGhostTemplate(data) {
  const className = data.className || '';
  
  return html`
    <div class="list-view list-view--loading ${className}">
      <div class="list-view__loading-message">
        Loading data...
      </div>
    </div>
  `;
}
