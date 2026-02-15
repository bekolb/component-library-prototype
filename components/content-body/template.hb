<div class="content-body{{#if class}} {{class}}{{/if}}"{{#if id}} id="{{id}}"{{/if}}>
  {{#if enableTTS}}
    <div class="content-body__enableTTS">enableTTS</div>
  {{/if}}
  {{#if customBlocks}}
    {{#each customBlocks}}
      <div class="content-body__item">{{{this}}}</div>
    {{/each}}
  {{/if}}
  {{#if embeddedAd}}<div class="content-body__embeddedAd">{{embeddedAd}}</div>{{/if}}
  {{#if maxImageWidth}}<div class="content-body__maxImageWidth">{{maxImageWidth}}</div>{{/if}}
  {{#if paywall}}<div class="content-body__paywall">{{paywall}}</div>{{/if}}
  {{#if adConfig}}<div class="content-body__adConfig">{{adConfig}}</div>{{/if}}
  {{#if counter}}<div class="content-body__counter">{{counter}}</div>{{/if}}
  {{#if indexed}}
    <div class="content-body__indexed">indexed</div>
  {{/if}}
  {{#if startIndex}}<div class="content-body__startIndex">{{startIndex}}</div>{{/if}}
  {{#if maxCount}}<div class="content-body__maxCount">{{maxCount}}</div>{{/if}}
  {{#if component}}<div class="content-body__component">{{component}}</div>{{/if}}
  {{#if blockType}}<div class="content-body__blockType">{{blockType}}</div>{{/if}}
  {{#if ads}}
    {{#each ads}}
      <div class="content-body__item">{{{this}}}</div>
    {{/each}}
  {{/if}}
  {{#if adOffsetUnit}}<div class="content-body__adOffsetUnit">{{adOffsetUnit}}</div>{{/if}}
  {{#if type}}<div class="content-body__type">{{type}}</div>{{/if}}
  {{#if data}}<div class="content-body__data">{{data}}</div>{{/if}}
  {{#if template}}<div class="content-body__template" data-template="{{template}}"></div>{{/if}}
</div>