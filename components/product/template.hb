<div class="product{{#if class}} {{class}}{{/if}}"{{#if id}} id="{{id}}"{{/if}}>
  {{#if productId}}<div class="product__productId">{{productId}}</div>{{/if}}
  {{#if localIssueFilter}}<div class="product__localIssueFilter">{{localIssueFilter}}</div>{{/if}}
  {{#if issue}}<div class="product__issue">{{issue}}</div>{{/if}}
  {{#if subscription}}<div class="product__subscription">{{subscription}}</div>{{/if}}
  {{#if publicationCompletion}}<div class="product__publicationCompletion">{{publicationCompletion}}</div>{{/if}}
  {{#if template}}<div class="product__template" data-template="{{template}}"></div>{{/if}}
</div>