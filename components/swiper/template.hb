<div class="swiper{{#if class}} {{class}}{{/if}}"{{#if id}} id="{{id}}"{{/if}}>
  {{#if type}}<div class="swiper__type">{{type}}</div>{{/if}}
  {{#if delay}}<div class="swiper__delay">{{delay}}</div>{{/if}}
  {{#if effect}}<div class="swiper__effect">{{effect}}</div>{{/if}}
  {{#if loop}}
    <div class="swiper__loop">loop</div>
  {{/if}}
  {{#if pagination}}
    <div class="swiper__pagination">pagination</div>
  {{/if}}
  {{#if navButtons}}
    <div class="swiper__navButtons">navButtons</div>
  {{/if}}
  {{#if tapEntry}}<div class="swiper__tapEntry">{{tapEntry}}</div>{{/if}}
  {{#if param}}<div class="swiper__param">{{param}}</div>{{/if}}
  {{#if paramScope}}<div class="swiper__paramScope">{{paramScope}}</div>{{/if}}
  {{#if height}}<div class="swiper__height">{{height}}</div>{{/if}}
  {{#if autoplay}}
    <div class="swiper__autoplay">autoplay</div>
  {{/if}}
  {{#if lazyloadDelay}}<div class="swiper__lazyloadDelay">{{lazyloadDelay}}</div>{{/if}}
  {{#if lazyload}}
    <div class="swiper__lazyload">lazyload</div>
  {{/if}}
  {{#if centeredSlides}}
    <div class="swiper__centeredSlides">centeredSlides</div>
  {{/if}}
  {{#if template}}<div class="swiper__template" data-template="{{template}}"></div>{{/if}}
</div>