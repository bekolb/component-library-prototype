<div class="search-field{{#if class}} {{class}}{{/if}}"{{#if id}} id="{{id}}"{{/if}}>
  {{#if param}}<div class="search-field__param">{{param}}</div>{{/if}}
  {{#if path}}<div class="search-field__path">{{path}}</div>{{/if}}
  {{#if label}}<div class="search-field__label">{{label}}</div>{{/if}}
  {{#if params}}<div class="search-field__params">{{params}}</div>{{/if}}
  {{#if publicationType}}<div class="search-field__publicationType">{{publicationType}}</div>{{/if}}
  {{#if placeholder}}<div class="search-field__placeholder">{{placeholder}}</div>{{/if}}
  {{#if template}}<div class="search-field__template" data-template="{{template}}"></div>{{/if}}
</div>