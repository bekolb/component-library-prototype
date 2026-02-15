<div class="toolbar{{#if class}} {{class}}{{/if}}"{{#if id}} id="{{id}}"{{/if}}>
  {{#if bookmark}}
    {{#each bookmark}}
      <div class="toolbar__item">{{{this}}}</div>
    {{/each}}
  {{/if}}
  {{#if deleteConfirm}}
    <div class="toolbar__deleteConfirm">deleteConfirm</div>
  {{/if}}
  {{#if actions}}
    {{#each actions}}
      <div class="toolbar__item">{{{this}}}</div>
    {{/each}}
  {{/if}}
  {{#if type}}<div class="toolbar__type">{{type}}</div>{{/if}}
  {{#if iconUrl}}<div class="toolbar__iconUrl">{{iconUrl}}</div>{{/if}}
  {{#if activeIconUrl}}<div class="toolbar__activeIconUrl">{{activeIconUrl}}</div>{{/if}}
  {{#if href}}<div class="toolbar__href">{{href}}</div>{{/if}}
  {{#if template}}<div class="toolbar__template" data-template="{{template}}"></div>{{/if}}
</div>