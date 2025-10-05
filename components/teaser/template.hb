<article class="teaser {{className}}">
  <div class="teaser__image-wrapper">
    <img src="{{image}}" alt="{{imageAlt}}" class="teaser__image" loading="lazy" />
  </div>
  <div class="teaser__content">
    <h3 class="teaser__title">{{title}}</h3>
    <p class="teaser__description">{{description}}</p>
    <a href="{{link}}" class="teaser__link">
      {{#if linkText}}{{linkText}}{{else}}Read More{{/if}}
    </a>
  </div>
</article>
