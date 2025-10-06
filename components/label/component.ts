import { LitElement, html, css } from 'lit';
import { customElement, property } from 'lit/decorators.js';

@customElement('label-component')
export class LabelComponent extends LitElement {
  @property({ type: String })
  text = '';

  @property({ type: String })
  htmlFor?: string;

  @property({ type: String })
  className = '';

  static styles = css`
    :host {
      display: inline-block;
    }

    .label {
      display: inline-block;
      font-family: var(--font-sans, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif);
      font-size: 14px;
      font-weight: 500;
      color: hsl(220, 9%, 15%);
      line-height: 1.5;
      margin: 0;
      padding: 0;
    }

    .label.required::after {
      content: " *";
      color: hsl(0, 72%, 55%);
    }

    .label.muted {
      color: hsl(220, 9%, 45%);
      font-weight: 400;
    }

    .label.bold {
      font-weight: 600;
    }

    :host(.dark) .label {
      color: hsl(220, 9%, 85%);
    }

    :host(.dark) .label.muted {
      color: hsl(220, 9%, 60%);
    }
  `;

  connectedCallback() {
    super.connectedCallback();
    console.log('Label component loaded:', this.text);
  }

  disconnectedCallback() {
    super.disconnectedCallback();
    console.log('Label component destroyed:', this.text);
  }

  render() {
    if (this.htmlFor) {
      return html`<label for="${this.htmlFor}" class="label ${this.className}">${this.text}</label>`;
    } else {
      return html`<span class="label ${this.className}">${this.text}</span>`;
    }
  }
}

export function createLabelComponent(params: any): HTMLElement {
  const element = document.createElement('label-component') as LabelComponent;
  element.text = params.text || '';
  element.htmlFor = params.htmlFor;
  element.className = params.className || '';
  return element;
}

declare global {
  interface HTMLElementTagNameMap {
    'label-component': LabelComponent;
  }
}
