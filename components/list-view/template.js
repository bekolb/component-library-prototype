import { html } from 'lit-html';
import { ifDefined } from 'lit-html/directives/if-defined.js';

export function listViewTemplate(data) {
  const layout = data.layout || 'vertical';
  const gap = data.gap;
  const className = data.className || '';
  const columns = data.columns;
  const items = data.items || [];
  const emptyMessage = data.emptyMessage || 'No items to display';
  
  const gapClass = gap ? `list-view--gap-${gap}` : '';
  
  return html`
    <div class="list-view list-view--${layout} ${gapClass} ${className}" 
         data-columns="${ifDefined(columns)}">
      ${items && items.length > 0
        ? items.map((item, index) => html`
            <div class="list-view__item" data-index="${index}">
              ${Object.entries(item).map(([key, value]) => 
                key ? html`
                  <div class="list-view__field" data-key="${key}">
                    ${value}
                  </div>
                ` : ''
              )}
            </div>
          `)
        : html`
            <div class="list-view__empty">
              ${emptyMessage}
            </div>
          `
      }
    </div>
  `;
}
