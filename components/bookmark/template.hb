<div class="bookmark{{#if class}} {{class}}{{/if}}"{{#if id}} id="{{id}}"{{/if}}>
  {{#if deleteConfirm}}
    <div class="bookmark__deleteConfirm">deleteConfirm</div>
  {{/if}}
  {{#if bookmarkTitleMessage}}<div class="bookmark__bookmarkTitleMessage">{{bookmarkTitleMessage}}</div>{{/if}}
  {{#if creationDateMessage}}<div class="bookmark__creationDateMessage">{{creationDateMessage}}</div>{{/if}}
  {{#if pageLabelMessage}}<div class="bookmark__pageLabelMessage">{{pageLabelMessage}}</div>{{/if}}
  {{#if template}}<div class="bookmark__template" data-template="{{template}}"></div>{{/if}}
</div>