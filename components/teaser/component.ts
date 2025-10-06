import { LitElement, html, css } from 'lit';
import { customElement, property } from 'lit/decorators.js';

@customElement('teaser-component')
export class TeaserComponent extends LitElement {
  @property({ type: String })
  image = '';

  @property({ type: String })
  imageAlt = '';

  @property({ type: String })
  title = '';

  @property({ type: String })
  description = '';

  @property({ type: String })
  link = '';

  @property({ type: String })
  linkText = 'Read More';

  @property({ type: String })
  className = '';

  static styles = css`
    :host {
      display: block;
    }

    .teaser {
      display: flex;
      flex-direction: column;
      background: hsl(0, 0%, 100%);
      border: 1px solid hsl(220, 9%, 92%);
      border-radius: 6px;
      overflow: hidden;
      transition: transform 0.2s ease, box-shadow 0.2s ease;
    }

    .teaser:hover {
      transform: translateY(-2px);
      box-shadow: 0 4px 12px hsla(220, 13%, 9%, 0.08);
    }

    .teaser__image-wrapper {
      width: 100%;
      aspect-ratio: 16 / 9;
      overflow: hidden;
      background: hsl(220, 9%, 95%);
    }

    .teaser__image {
      width: 100%;
      height: 100%;
      object-fit: cover;
      transition: transform 0.3s ease;
    }

    .teaser:hover .teaser__image {
      transform: scale(1.05);
    }

    .teaser__content {
      padding: 1.5rem;
      display: flex;
      flex-direction: column;
      gap: 0.75rem;
    }

    .teaser__title {
      font-size: 1.25rem;
      font-weight: 600;
      color: hsl(220, 9%, 15%);
      margin: 0;
      line-height: 1.3;
    }

    .teaser__description {
      font-size: 0.875rem;
      color: hsl(220, 9%, 45%);
      line-height: 1.5;
      margin: 0;
    }

    .teaser__link {
      display: inline-flex;
      align-items: center;
      font-size: 0.875rem;
      font-weight: 500;
      color: hsl(210, 100%, 50%);
      text-decoration: none;
      margin-top: 0.25rem;
      transition: color 0.2s ease;
    }

    .teaser__link:hover {
      color: hsl(210, 100%, 40%);
    }

    .teaser__link::after {
      content: "→";
      margin-left: 0.375rem;
      transition: transform 0.2s ease;
    }

    .teaser__link:hover::after {
      transform: translateX(3px);
    }

    :host(.dark) .teaser {
      background: hsl(220, 13%, 13%);
      border-color: hsl(220, 13%, 16%);
    }

    :host(.dark) .teaser:hover {
      box-shadow: 0 4px 12px hsla(220, 13%, 0%, 0.4);
    }

    :host(.dark) .teaser__image-wrapper {
      background: hsl(220, 13%, 17%);
    }

    :host(.dark) .teaser__title {
      color: hsl(220, 9%, 85%);
    }

    :host(.dark) .teaser__description {
      color: hsl(220, 9%, 60%);
    }

    :host(.dark) .teaser__link {
      color: hsl(210, 100%, 60%);
    }

    :host(.dark) .teaser__link:hover {
      color: hsl(210, 100%, 70%);
    }
  `;

  connectedCallback() {
    super.connectedCallback();
    console.log('Teaser component loaded:', this.title);
  }

  disconnectedCallback() {
    super.disconnectedCallback();
    console.log('Teaser component destroyed:', this.title);
  }

  render() {
    return html`
      <article class="teaser ${this.className}">
        <div class="teaser__image-wrapper">
          <img src="${this.image}" alt="${this.imageAlt}" class="teaser__image" loading="lazy" />
        </div>
        <div class="teaser__content">
          <h3 class="teaser__title">${this.title}</h3>
          <p class="teaser__description">${this.description}</p>
          <a href="${this.link}" class="teaser__link">
            ${this.linkText || 'Read More'}
          </a>
        </div>
      </article>
    `;
  }
}

export function createTeaserComponent(params: any): HTMLElement {
  const element = document.createElement('teaser-component') as TeaserComponent;
  element.image = params.image || '';
  element.imageAlt = params.imageAlt || '';
  element.title = params.title || '';
  element.description = params.description || '';
  element.link = params.link || '';
  element.linkText = params.linkText || 'Read More';
  element.className = params.className || '';
  return element;
}

declare global {
  interface HTMLElementTagNameMap {
    'teaser-component': TeaserComponent;
  }
}
