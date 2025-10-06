import { LitElement, html, css } from 'lit';
import { customElement, property } from 'lit/decorators.js';

@customElement('list-view-component')
export class ListViewComponent extends LitElement {
  @property({ type: Array })
  items: any[] = [];

  @property({ type: String })
  layout = 'vertical';

  @property({ type: String })
  gap = 'medium';

  @property({ type: String })
  className = '';

  @property({ type: Number })
  columns = 3;

  @property({ type: String })
  emptyMessage = 'No items to display';

  static styles = css`
    :host {
      display: block;
    }

    .list-view {
      display: flex;
      width: 100%;
    }

    .list-view--vertical {
      flex-direction: column;
    }

    .list-view--horizontal {
      flex-direction: row;
      overflow-x: auto;
    }

    .list-view--grid {
      display: grid;
      grid-template-columns: repeat(var(--columns, 3), 1fr);
    }

    .list-view--gap-small {
      gap: 0.5rem;
    }

    .list-view--gap-medium {
      gap: 1rem;
    }

    .list-view--gap-large {
      gap: 1.5rem;
    }

    .list-view__item {
      padding: 1rem;
      background: hsl(0, 0%, 100%);
      border: 1px solid hsl(220, 9%, 92%);
      border-radius: 6px;
      transition: box-shadow 0.2s ease;
    }

    .list-view__item:hover {
      box-shadow: 0 2px 8px hsla(220, 13%, 9%, 0.06);
    }

    .list-view--horizontal .list-view__item {
      flex-shrink: 0;
      min-width: 250px;
    }

    .list-view__field {
      margin-bottom: 0.5rem;
      font-size: 0.875rem;
      color: hsl(220, 9%, 15%);
      line-height: 1.5;
    }

    .list-view__field:last-child {
      margin-bottom: 0;
    }

    .list-view__empty {
      width: 100%;
      padding: 3rem 1rem;
      text-align: center;
      color: hsl(220, 9%, 45%);
      font-size: 0.875rem;
    }

    :host(.dark) .list-view__item {
      background: hsl(220, 13%, 13%);
      border-color: hsl(220, 13%, 16%);
    }

    :host(.dark) .list-view__item:hover {
      box-shadow: 0 2px 8px hsla(220, 13%, 0%, 0.3);
    }

    :host(.dark) .list-view__field {
      color: hsl(220, 9%, 85%);
    }

    :host(.dark) .list-view__empty {
      color: hsl(220, 9%, 60%);
    }
  `;

  connectedCallback() {
    super.connectedCallback();
    console.log('List-view component loaded');
  }

  disconnectedCallback() {
    super.disconnectedCallback();
    console.log('List-view component destroyed');
  }

  render() {
    const layoutClass = `list-view--${this.layout}`;
    const gapClass = `list-view--gap-${this.gap}`;
    const classes = `list-view ${layoutClass} ${gapClass} ${this.className}`;

    if (!this.items || this.items.length === 0) {
      return html`
        <div class="${classes}">
          <div class="list-view__empty">${this.emptyMessage}</div>
        </div>
      `;
    }

    return html`
      <div class="${classes}" style="--columns: ${this.columns}" data-columns="${this.columns}">
        ${this.items.map((item, index) => html`
          <div class="list-view__item" data-index="${index}">
            ${Object.entries(item).map(([key, value]) => html`
              <div class="list-view__field" data-key="${key}">
                <strong>${key}:</strong> ${value}
              </div>
            `)}
          </div>
        `)}
      </div>
    `;
  }
}

export function createListViewComponent(params: any): HTMLElement {
  const element = document.createElement('list-view-component') as ListViewComponent;
  element.items = params.items || [];
  element.layout = params.layout || 'vertical';
  element.gap = params.gap || 'medium';
  element.className = params.className || '';
  element.columns = params.columns || 3;
  element.emptyMessage = params.emptyMessage || 'No items to display';
  return element;
}

declare global {
  interface HTMLElementTagNameMap {
    'list-view-component': ListViewComponent;
  }
}
