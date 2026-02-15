<div>
    {{#if state.processing}}
        {{#if domHelper.leanDom}}
            <div class="pxp-spinner button-spinner"></div>
        {{else}}
            <div class="storefront-spinner" class="button-spinner"></div>
        {{/if}}
    {{/if}}
    <span
    ></span>
</div>