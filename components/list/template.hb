<div class="list{{#if class}} {{class}}{{/if}}"{{#if id}} id="{{id}}"{{/if}}>
  {{#if tag}}<div class="list__tag">{{tag}}</div>{{/if}}
  {{#if template}}<div class="list__template" data-template="{{template}}"></div>{{/if}}
  {{#if paramScope}}<div class="list__paramScope">{{paramScope}}</div>{{/if}}
  {{#if init}}
    <div class="list__init">init</div>
  {{/if}}
  {{#if multi}}
    <div class="list__multi">multi</div>
  {{/if}}
  {{#if action}}<div class="list__action">{{action}}</div>{{/if}}
  {{#if reset}}
    <div class="list__reset">reset</div>
  {{/if}}
  {{#if selectAll}}
    <div class="list__selectAll">selectAll</div>
  {{/if}}
  {{#if unSelectAll}}
    <div class="list__unSelectAll">unSelectAll</div>
  {{/if}}
  {{#if ripple}}
    <div class="list__ripple">ripple</div>
  {{/if}}
  {{#if tapEntry}}<div class="list__tapEntry">{{tapEntry}}</div>{{/if}}
  {{#if tap}}<div class="list__tap">{{tap}}</div>{{/if}}
  {{#if errorMessage}}<div class="list__errorMessage">{{errorMessage}}</div>{{/if}}
  {{#if errorButtonLabel}}<div class="list__errorButtonLabel">{{errorButtonLabel}}</div>{{/if}}
  {{#if centered}}
    <div class="list__centered">centered</div>
  {{/if}}
  {{#if groupHeader}}<div class="list__groupHeader">{{groupHeader}}</div>{{/if}}
  {{#if groupTemplate}}<div class="list__groupTemplate">{{groupTemplate}}</div>{{/if}}
  {{#if lengthLimit}}<div class="list__lengthLimit">{{lengthLimit}}</div>{{/if}}
  {{#if groupedEntries}}<div class="list__groupedEntries">{{groupedEntries}}</div>{{/if}}
  {{#if plural}}<div class="list__plural">{{plural}}</div>{{/if}}
  {{#if maxLoadMoreRetries}}<div class="list__maxLoadMoreRetries">{{maxLoadMoreRetries}}</div>{{/if}}
</div>