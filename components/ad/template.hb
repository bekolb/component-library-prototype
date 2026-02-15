<div class="ad{{#if class}} {{class}}{{/if}}"{{#if id}} id="{{id}}"{{/if}}>
  {{#if adId}}<div class="ad__adId">{{adId}}</div>{{/if}}
  {{#if imageHeight}}<div class="ad__imageHeight">{{imageHeight}}</div>{{/if}}
  {{#if condition}}<div class="ad__condition">{{condition}}</div>{{/if}}
  {{#if autoResize}}<div class="ad__autoResize"></div>{{/if}}
  {{#if targeting}}
  <div class="ad__targeting">
    {{#each targeting}}
      <div class="ad__targeting-item">{{this}}</div>
    {{/each}}
  </div>
  {{/if}}
  {{#if template}}<div class="ad__template">{{template}}</div>{{/if}}
</div>