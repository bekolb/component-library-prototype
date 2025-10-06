import { html } from 'lit-html';

export function teaserTemplate(data) {
  return html`
    <article class="teaser ${data.className || ''}">
      <div class="teaser__image-wrapper">
        <img src="${data.image}" alt="${data.imageAlt}" class="teaser__image" loading="lazy" />
      </div>
      <div class="teaser__content">
        <h3 class="teaser__title">${data.title}</h3>
        <p class="teaser__description">${data.description}</p>
        <a href="${data.link}" class="teaser__link">
          ${data.linkText || 'Read More'}
        </a>
      </div>
    </article>
  `;
}
