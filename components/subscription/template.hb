{{#if subscription}}
    <!-- ISSUES template -->
    {{#if true}}
        {{#if config}}
            {{#if displayedIssues}}
                <div class="subscription-issues stacked">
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
            ></h3>
            {{#if issuesPromotionMessage}}
                <p
                    class="subscription-issues-promotion"
                ></p>
            {{/if}}
            <button
                class="action-button"
                disabled="{{!subscription.price}}"
            >
                {{#if domHelper.leanDom}}
                    {{#if purchaseLoading}}
                        <div class="pxp-spinner button-spinner"></div>
                    {{/if}}
                {{else}}
                    {{#if purchaseLoading}}
                        <div class="storefront-spinner" class="button-spinner"></div>
                    {{/if}}
                {{/if}}
                {{#if subscription.price}}
                    <span
                    ></span>
                {{else}}
                    <span></span>
                {{/if}}
            </button>
        {{/if}}
        {{#if domHelper.leanDom}}
            {{#if config}}
                <div class="pxp-spinner subscription-loading"></div>
            {{/if}}
        {{else}}
            {{#if config}}
                <div class="storefront-spinner" class="subscription-loading"></div>
            {{/if}}
        {{/if}}
    {{else}}
        <div class="subscription-info">
            <h3
                class="subscription-title"
            ></h3>
            {{#if active}}
                <div
                    class="subscription-purchased"
                    storefrontTranslate="SUBSCRIPTION_PURCHASED"
                ></div>
            {{/if}}
        </div>
        {{#if subscription.price}}
            <div class="subscription-price">
                {{#if subscription.trial}}
                    <div
                        class="subscription-price-trial"
                    ></div>
                    <div
                        class="subscription-price-final"
                    ></div>
                {{else if subscription.introductoryPrice}}
                    <div
                        class="subscription-price-introductory"
                    ></div>
                    <div
                        class="subscription-price-final"
                    ></div>
                {{else if subscription.discount}}
                    <div
                        class="subscription-price-discount"
                    ></div>
                    <div
                        class="subscription-price-final"
                    ></div>
                {{else}}
                    <div
                        class="subscription-price-regular"
                    ></div>
                {{/if}}
            </div>
        {{/if}}
        <!-- details template specific -->
        {{#if true}}
            <div
                class="subscription-description"
            ></div>
        {{/if}}
        {{#each customMessages}}
            <div
                class="issue-custom-message {{message.class}}"
            ></div>
        {{/each}}
        <!-- END details template specific -->
        {{#if domHelper.leanDom}}
            {{#if config}}
                <div class="pxp-spinner button-spinner"></div>
            {{/if}}
        {{else}}
            {{#if config}}
                <div class="storefront-spinner" class="button-spinner"></div>
            {{/if}}
        {{/if}}
        {{#if subscription.price}}
            <span></span>
        {{/if}}
    {{/if}}
{{else if fallback}}
    
{{/if}}