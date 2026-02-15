<div class="coupon{{#if class}} {{class}}{{/if}}"{{#if id}} id="{{id}}"{{/if}}>
  {{#if couponValidAction}}<div class="coupon__couponValidAction">{{couponValidAction}}</div>{{/if}}
  {{#if template}}<div class="coupon__template" data-template="{{template}}"></div>{{/if}}
</div>