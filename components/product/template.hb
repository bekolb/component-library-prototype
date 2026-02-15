{{#if childConfig}}
    <div class="pxp-product" data-product-id="{{productId}}">
        {{#if issue}}<div class="pxp-issue">{{issue}}</div>{{/if}}
        {{#if subscription}}<div class="pxp-subscription"></div>{{/if}}
        {{#if publicationCompletion}}<div class="pxp-publication-completion"></div>{{/if}}
    </div>
{{/if}}
