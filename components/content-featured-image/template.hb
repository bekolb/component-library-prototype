<div class="content-featured-image{{#if class}} {{class}}{{/if}}"{{#if id}} id="{{id}}"{{/if}}>
  {{#if thumbnailReference}}<div class="content-featured-image__thumbnailReference">{{thumbnailReference}}</div>{{/if}}
  {{#if propertyReference}}<div class="content-featured-image__propertyReference">{{propertyReference}}</div>{{/if}}
  {{#if fallbackToDefault}}
    <div class="content-featured-image__fallbackToDefault">fallbackToDefault</div>
  {{/if}}
  {{#if hideCaption}}
    <div class="content-featured-image__hideCaption">hideCaption</div>
  {{/if}}
  {{#if coverHeight}}<div class="content-featured-image__coverHeight">{{coverHeight}}</div>{{/if}}
  {{#if template}}<div class="content-featured-image__template" data-template="{{template}}"></div>{{/if}}
</div>