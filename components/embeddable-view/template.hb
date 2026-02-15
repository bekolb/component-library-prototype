<div class="embeddable-view{{#if class}} {{class}}{{/if}}"{{#if id}} id="{{id}}"{{/if}}>
  {{#if name}}<div class="embeddable-view__name">{{name}}</div>{{/if}}
  {{#if embeddedParams}}
    <div class="embeddable-view__embeddedParams">embeddedParams</div>
  {{/if}}
  {{#if template}}<div class="embeddable-view__template" data-template="{{template}}"></div>{{/if}}
</div>