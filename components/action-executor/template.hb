<div class="action-executor{{#if class}} {{class}}{{/if}}"{{#if id}} id="{{id}}"{{/if}}>
  {{#if message}}<div class="action-executor__message">{{message}}</div>{{/if}}
  {{#if variables}}
    {{#each variables}}
      <div class="action-executor__item">{{{this}}}</div>
    {{/each}}
  {{/if}}
  {{#if mode}}<div class="action-executor__mode">{{mode}}</div>{{/if}}
  {{#if action}}<div class="action-executor__action">{{action}}</div>{{/if}}
  {{#if template}}<div class="action-executor__template" data-template="{{template}}"></div>{{/if}}
</div>