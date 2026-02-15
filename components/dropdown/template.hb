<div class="dropdown{{#if class}} {{class}}{{/if}}"{{#if id}} id="{{id}}"{{/if}}>
  {{#if name}}<div class="dropdown__name">{{name}}</div>{{/if}}
  {{#if staticEntries}}
    {{#each staticEntries}}
      <div class="dropdown__item">{{{this}}}</div>
    {{/each}}
  {{/if}}
  {{#if reset}}
    <div class="dropdown__reset">reset</div>
  {{/if}}
  {{#if paramScope}}<div class="dropdown__paramScope">{{paramScope}}</div>{{/if}}
  {{#if template}}<div class="dropdown__template" data-template="{{template}}"></div>{{/if}}
</div>