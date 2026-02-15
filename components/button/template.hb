<div class="button{{#if class}} {{class}}{{/if}}"{{#if id}} id="{{id}}"{{/if}}>
  {{#if url}}<div class="button__url">{{url}}</div>{{/if}}
  {{#if cssClasses}}
    {{#each cssClasses}}
      <div class="button__item">{{{this}}}</div>
    {{/each}}
  {{/if}}
  {{#if iconLeft}}<div class="button__iconLeft">{{iconLeft}}</div>{{/if}}
  {{#if iconRight}}<div class="button__iconRight">{{iconRight}}</div>{{/if}}
  {{#if template}}<div class="button__template" data-template="{{template}}"></div>{{/if}}
</div>