import { LitElement, html, css, unsafeCSS } from 'lit';
import { customElement, property } from 'lit/decorators.js';
import { unsafeHTML } from 'lit/directives/unsafe-html.js';
import { ifDefined } from 'lit/directives/if-defined.js';

@customElement('container-component')
export class ContainerComponent extends LitElement {
  @property({ type: String })
  element = 'div';

  @property({ type: String })
  className = '';

  @property({ type: String })
  containerId?: string;

  @property({ type: Array })
  childrenContent: string[] = [];

  static styles = css`
    :host {
      display: block;
    }

    .container {
      display: block;
      width: 100%;
      box-sizing: border-box;
    }

    .container.padding-sm {
      padding: 0.75rem;
    }

    .container.padding-md {
      padding: 1.5rem;
    }

    .container.padding-lg {
      padding: 2.5rem;
    }

    .container.max-width-sm {
      max-width: 640px;
      margin-left: auto;
      margin-right: auto;
    }

    .container.max-width-md {
      max-width: 768px;
      margin-left: auto;
      margin-right: auto;
    }

    .container.max-width-lg {
      max-width: 1024px;
      margin-left: auto;
      margin-right: auto;
    }

    .container.max-width-xl {
      max-width: 1280px;
      margin-left: auto;
      margin-right: auto;
    }

    .container.flex {
      display: flex;
      gap: 1rem;
    }

    .container.flex.column {
      flex-direction: column;
    }

    .container.flex.center {
      align-items: center;
      justify-content: center;
    }

    .container.flex.space-between {
      justify-content: space-between;
    }

    .container.grid {
      display: grid;
      gap: 1rem;
    }

    .container.grid.cols-2 {
      grid-template-columns: repeat(2, 1fr);
    }

    .container.grid.cols-3 {
      grid-template-columns: repeat(3, 1fr);
    }

    .container.grid.cols-4 {
      grid-template-columns: repeat(4, 1fr);
    }

    .container.bg-muted {
      background: hsl(220, 9%, 95%);
    }

    .container.bg-card {
      background: hsl(0, 0%, 100%);
      border: 1px solid hsl(220, 9%, 92%);
      border-radius: 6px;
    }

    :host(.dark) .container.bg-muted {
      background: hsl(220, 13%, 17%);
    }

    :host(.dark) .container.bg-card {
      background: hsl(220, 13%, 13%);
      border-color: hsl(220, 13%, 16%);
    }
  `;

  connectedCallback() {
    super.connectedCallback();
    console.log('Container component loaded');
  }

  disconnectedCallback() {
    super.disconnectedCallback();
    console.log('Container component destroyed');
  }

  render() {
    const classes = `container ${this.className}`;
    const content = this.childrenContent && this.childrenContent.length > 0
      ? this.childrenContent.map(child => unsafeHTML(child))
      : html`<slot></slot>`;

    switch (this.element) {
      case 'section':
        return html`<section class="${classes}" id="${ifDefined(this.containerId)}">${content}</section>`;
      case 'article':
        return html`<article class="${classes}" id="${ifDefined(this.containerId)}">${content}</article>`;
      case 'aside':
        return html`<aside class="${classes}" id="${ifDefined(this.containerId)}">${content}</aside>`;
      case 'main':
        return html`<main class="${classes}" id="${ifDefined(this.containerId)}">${content}</main>`;
      case 'header':
        return html`<header class="${classes}" id="${ifDefined(this.containerId)}">${content}</header>`;
      case 'footer':
        return html`<footer class="${classes}" id="${ifDefined(this.containerId)}">${content}</footer>`;
      case 'nav':
        return html`<nav class="${classes}" id="${ifDefined(this.containerId)}">${content}</nav>`;
      default:
        return html`<div class="${classes}" id="${ifDefined(this.containerId)}">${content}</div>`;
    }
  }
}

export function createContainerComponent(params: any): HTMLElement {
  const element = document.createElement('container-component') as ContainerComponent;
  element.element = params.element || 'div';
  element.className = params.className || '';
  element.containerId = params.id;
  element.childrenContent = params.children || [];
  return element;
}

declare global {
  interface HTMLElementTagNameMap {
    'container-component': ContainerComponent;
  }
}
