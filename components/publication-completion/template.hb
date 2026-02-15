{{#if config}}
    {{#if fallback}}
        {{#if displayedIssues}}
            <div class="publication-completion-issues stacked top-even-centered">
                {{#if domHelper.leanDom}}
                    {{#each displayedIssues}}
                        <div
                            class="pxp-image"
                            src="{{issue.thumbnails.default}}"
                        ></div>
                    {{/each}}
                {{else}}
                    {{#each displayedIssues}}
                        <div class="storefront-image"
                            src="{{issue.thumbnails.default}}"
                        ></div>
                    {{/each}}
                {{/if}}
            </div>
        {{/if}}
        <h3
            class="title"
        ></h3>
        <p
            class="promotion-text"
        ></p>
        <button
            class="button-purchase action-button"
            disabled="{{purchaseLoading}}"
        >
            <span
            ></span>
            {{#if domHelper.leanDom}}
                {{#if purchaseLoading}}
                    <div class="pxp-spinner button-spinner"></div>
                {{/if}}
            {{else}}
                {{#if purchaseLoading}}
                    <div class="storefront-spinner" class="button-spinner"></div>
                {{/if}}
            {{/if}}
        </button>
    {{/if}}

    {{#if fallback}}
        
    {{/if}}

    {{#if error}}
        <p
            class="publication-completion-error"
            storefrontTranslate="ERROR_PUBLICATION_COMPLETION"
        ></p>
    {{/if}}
{{/if}}
{{#if config}}
    {{#if domHelper.leanDom}}
        <div class="pxp-spinner publication-completion-loading"></div>
    {{else}}
        <div class="storefront-spinner" class="publication-completion-loading"></div>
    {{/if}}
{{/if}}