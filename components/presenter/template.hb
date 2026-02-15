<div class="presenter{{#if class}} {{class}}{{/if}}"{{#if id}} id="{{id}}"{{/if}}>
  {{#if type}}<div class="presenter__type">{{type}}</div>{{/if}}
  {{#if uuid}}<div class="presenter__uuid">{{uuid}}</div>{{/if}}
  {{#if template}}<div class="presenter__template" data-template="{{template}}"></div>{{/if}}
</div>