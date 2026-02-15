{{#if config}}
    {{#unless fallback}}
        {{#if displayedIssues}}
            <div class="publication-completion-issues stacked top-even-centered">
                {{#each displayedIssues}}
                    <div class="pxp-image" data-src="{{thumbnails.default}}"></div>
                {{/each}}
            </div>
        {{/if}}
        <h3 class="title">{{config.titleMessage}}</h3>
        <p class="promotion-text">{{config.promotionTextMessage}}</p>
        <button class="button-purchase action-button">
            <span>{{config.purchaseButtonMessage}}</span>
            {{#if purchaseLoading}}
                <div class="pxp-spinner button-spinner"></div>
            {{/if}}
        </button>
    {{/unless}}
    {{#if fallback}}
        <div class="publication-completion-fallback"></div>
    {{/if}}
    {{#if error}}
        <p class="publication-completion-error">An error occurred</p>
    {{/if}}
{{/if}}
