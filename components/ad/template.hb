<div class="ad{{#if class}} {{class}}{{/if}}"{{#if id}} id="{{id}}"{{/if}}>
  {{#if adId}}<div class="ad__adId">{{adId}}</div>{{/if}}
  {{#if imageHeight}}<div class="ad__imageHeight">{{imageHeight}}</div>{{/if}}
  {{#if condition}}<div class="ad__condition">{{condition}}</div>{{/if}}
  {{#if autoResize}}
    <div class="ad__autoResize">autoResize</div>
  {{/if}}
  {{#if targeting}}
    {{#each targeting}}
      <div class="ad__item">{{{this}}}</div>
    {{/each}}
  {{/if}}
  {{#if template}}<div class="ad__template" data-template="{{template}}"></div>{{/if}}
</div>