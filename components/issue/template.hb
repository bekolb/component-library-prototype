{{#if issue}}
    {{#if issuePath}}
        {{#if config.hideComponents}}
            <a
                href="{{issuePath}}"
                class="issue-image"
                aria-label="{{issue.name}}"
            >
                <div
                    class="pxp-image"
                    data-src="{{issue.thumbnails.default}}"
                ></div>
                {{#if coverLoading}}
                    <div class="pxp-spinner"></div>
                {{/if}}
                {{#if showUpdateBehavior}}
                    <div class="issue-update-badge">
                        <span>Updated</span>
                    </div>
                {{/if}}
                {{#if showProgress}}
                    <div class="pxp-progress" data-type="{{getProgressType}}"></div>
                {{/if}}
            </a>
        {{/if}}

        {{#if config.hideComponents}}
            <a
                href="{{issuePath}}"
                class="issue-data"
            >
                <div class="issue-data-inner"></div>
            </a>
        {{/if}}
    {{else}}
        {{#if config.hideComponents}}
            <div
                class="issue-image"
                role="{{hasTapCoverAction}}"
            >
                <div
                    class="pxp-image"
                    data-src="{{issue.thumbnails.default}}"
                ></div>
                {{#if coverLoading}}
                    <div class="pxp-spinner"></div>
                {{/if}}
                {{#if showUpdateBehavior}}
                    <div class="issue-update-badge">
                        <span>Updated</span>
                    </div>
                {{/if}}
                {{#if showProgress}}
                    <div class="pxp-progress" data-type="{{getProgressType}}"></div>
                {{/if}}
            </div>
        {{/if}}

        {{#if config.hideComponents}}
            <div
                class="issue-data"
                role="{{hasTapIssueAction}}"
            >
                <div class="issue-data-inner"></div>
            </div>
        {{/if}}
    {{/if}}
{{else}}
    <div class="issue-image">
        <div class="pxp-image"></div>
    </div>
    <div class="issue-data">
        <h3 class="issue-title"></h3>
        <div class="issue-description"></div>
    </div>

    {{#if dataSourceError}}
        <div class="issue-error">
            <span>Issue error</span>
            <button class="action-button">Retry</button>
        </div>
    {{/if}}
{{/if}}

{{#if config.hideComponents}}
    <h3 class="issue-publication-title">
        <span>{{issue.publicationName}}</span>
    </h3>
{{/if}}

{{#if config.hideComponents}}
    <h3
        class="issue-title"
        aria-label="{{issue.name}}"
    >
        <span>{{issue.name}}</span>
    </h3>
{{/if}}

{{#if showCheck}}
    <i class="icon icon-check-bg"></i>
{{/if}}

{{#if issue.publicationDate}}
    <div class="issue-pub-date">
        {{issue.publicationDate}}
    </div>
{{/if}}

{{#if issue.description}}
    <div class="issue-description">{{{issue.description}}}</div>
    <span class="issue-description-expand-toggle">
        <span>Show more</span>
        <i class="icon icon-arrow-down"></i>
    </span>
{{/if}}

{{#if config.hideComponents}}
    <div class="issue-properties">
        {{#each visibleProperties}}
            <div
                class="issue-property issue-property-{{this.key}} issue-property-{{this.key}}-{{this.value}}"
            >
                <span>{{this.value}}</span>
                <i
                    class="icon icon-{{this.key}} icon-{{this.value}} icon-{{this.key}}-{{this.value}}"
                ></i>
            </div>
        {{/each}}
    </div>
{{/if}}

{{#if showCategories}}
    <div class="issue-categories">
        {{#each displayedCategories}}
            <div class="issue-category issue-category-{{this.id}}">
                <span>{{this.name}}</span>
                <i class="icon icon-{{this.id}}"></i>
            </div>
        {{/each}}
    </div>
{{/if}}

{{#if config.hideComponents}}
    <div class="issue-tags">
        {{#each tags}}
            <div class="issue-tag issue-tag-{{this}}">
                <span>{{this}}</span>
                <i class="icon icon-{{this}}"></i>
            </div>
        {{/each}}
    </div>
{{/if}}

{{#each customMessages}}
    <div class="issue-custom-message {{this.class}}">{{{this.text}}}</div>
{{/each}}

<div class="issue-actions">
    {{#if config.sharing}}
        <button
            class="icon icon-share"
            aria-label="share"
        ></button>
    {{/if}}

    {{#if config.bookmark}}
        <button
            class="icon {{#if bookmark}}icon-bookmark-active{{else}}icon-bookmark{{/if}}"
            aria-label="Bookmark: {{issue.name}}"
        ></button>
    {{/if}}

    {{#if installState}}
        {{#if locked}}
            <button class="button-read action-button">
                <span>Read</span>
                {{#if openLoading}}
                    <div class="pxp-spinner button-spinner"></div>
                {{/if}}
            </button>
        {{/if}}

        {{#if hasPreview}}
            <button class="button-preview action-button">
                <span>Preview</span>
                {{#if previewLoading}}
                    <div class="pxp-spinner button-spinner"></div>
                {{/if}}
            </button>
        {{/if}}

        {{#if downloadOptions}}
            {{#if installState.downloading}}
                {{#if showCancel}}
                    <button class="button-cancel action-button">
                        <span>Cancel</span>
                        {{#if deleteLoading}}
                            <div class="pxp-spinner button-spinner"></div>
                        {{/if}}
                    </button>
                {{/if}}
            {{/if}}

            {{#unless installState.downloading}}
                {{#if isDownloadable}}
                    <button class="button-download action-button">
                        <span>Download</span>
                        {{#if downloadLoading}}
                            <div class="pxp-spinner button-spinner"></div>
                        {{/if}}
                    </button>
                {{/if}}
            {{/unless}}

            {{#if showDelete}}
                <button class="button-delete action-button">
                    <span>Delete</span>
                    {{#if deleteLoading}}
                        <div class="pxp-spinner button-spinner"></div>
                    {{/if}}
                </button>
            {{/if}}

            {{#if installState}}
                <button class="button-state action-button {{#if installState.downloading}}button-state-downloading{{/if}}">
                    <span>{{installState.label}}</span>
                    {{#if deleteLoading}}
                        <div class="pxp-spinner button-spinner"></div>
                    {{/if}}
                    {{#if showProgress}}
                        <div class="pxp-progress" data-type="{{getProgressType}}"></div>
                        <p class="progress-percentage">{{installState.progress}}%</p>
                    {{/if}}
                </button>
            {{/if}}
        {{/if}}
    {{/if}}

    {{#if purchaseOptions}}
        {{#if purchaseOptions.purchase}}
            <button class="button-purchase action-button">
                {{#if purchaseLoading}}
                    <span>Loading...</span>
                {{else if purchaseUnavailable}}
                    <span>Unavailable</span>
                {{else if price}}
                    <span>Purchase</span>
                {{/if}}
                {{#if purchaseLoading}}
                    <div class="pxp-spinner button-spinner"></div>
                {{/if}}
            </button>
        {{/if}}

        {{#if purchaseOptions.subscribe}}
            <button class="button-subscribe action-button">Subscribe</button>
        {{/if}}

        {{#unless loggedIn}}
            <button class="button-login action-button">Login</button>
        {{/unless}}

        {{#if purchaseOptions.coupon}}
            <button class="button-coupon action-button">Coupon</button>
        {{/if}}
    {{/if}}

    {{#each customButtons}}
        <div class="pxp-button button-custom">{{{this.html}}}</div>
    {{/each}}
</div>

{{#if installState}}
    <div class="issue-state">
        {{#if showProgress}}
            <div class="pxp-progress" data-type="{{getProgressType}}"></div>
        {{/if}}
        {{#if locked}}
            <button
                class="icon icon-download-circle"
                aria-label="download"
            ></button>
        {{/if}}
        {{#if showDeleteIcon}}
            <button
                class="icon icon-delete"
                aria-label="delete"
            ></button>
        {{/if}}
        {{#if downloadLoading}}
            <div class="pxp-spinner button-spinner"></div>
        {{/if}}
    </div>
{{/if}}