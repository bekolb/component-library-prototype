{{#if subscription}}
    {{#if displayedIssues}}
        <div class="subscription-issues stacked">
            {{#each displayedIssues}}
                <div class="pxp-image" data-src="{{thumbnails.default}}"></div>
            {{/each}}
        </div>
    {{/if}}
    <h3 class="subscription-title">{{subscription.name}}</h3>
    {{#if issuesPromotionMessage}}
        <p class="subscription-issues-promotion">{{issuesPromotionMessage}}</p>
    {{/if}}
    <button class="action-button button-purchase">
        <span>Purchase</span>
        {{#if purchaseLoading}}
            <div class="pxp-spinner button-spinner"></div>
        {{/if}}
    </button>
    {{#if subscription.description}}
        <div class="subscription-description">{{{subscription.description}}}</div>
    {{/if}}
{{/if}}
