{{#if content}}
    {{#if contentPath}}
        {{#if config.hideComponents.cover}}
            <a
                href="{{contentPath}}"
                class="content-image"
                aria-label="{{content.name}}"
            >
                <div
                    class="pxp-image"
                    data-src="{{content.thumbnails.default}}"
                ></div>
                {{#if coverLoading}}
                    <div class="pxp-spinner"></div>
                {{/if}}
                {{#if showUpdateBehavior}}
                    <div class="content-update-badge">
                        <span>Updated</span>
                    </div>
                {{/if}}
                {{#if isDownloadInProgress}}
                    <div
                        class="pxp-progress"
                        data-type="{{getProgressType}}"
                    ></div>
                {{/if}}
            </a>
        {{/if}}

        {{#if config.hideComponents.allData}}
            <a href="{{contentPath}}" class="content-data">
                <div class="content-data-inner"></div>
            </a>
        {{/if}}
    {{else}}
        {{#if config.hideComponents.cover}}
            <div
                class="content-image"
                role="{{hasTapCoverAction}}"
                aria-label="{{content.name}}"
            >
                <div
                    class="pxp-image"
                    data-src="{{content.thumbnails.default}}"
                ></div>
                {{#if coverLoading}}
                    <div class="pxp-spinner"></div>
                {{/if}}
                {{#if showUpdateBehavior}}
                    <div class="content-update-badge">
                        <span>Updated</span>
                    </div>
                {{/if}}
                {{#if isDownloadInProgress}}
                    <div
                        class="pxp-progress"
                        data-type="{{getProgressType}}"
                    ></div>
                {{/if}}
            </div>
        {{/if}}
        {{#if config.hideComponents.allData}}
            <div class="content-data">
                <div class="content-data-inner"></div>
            </div>
        {{/if}}
    {{/if}}
{{else}}
    <div class="content-image">
        <div class="pxp-image"></div>
    </div>
    <div class="content-data">
        <h3 class="content-title"></h3>
        <div class="content-description"></div>
    </div>

    {{#if dataSourceError}}
        <div class="content-error">
            <span>Content error</span>
            <button class="action-button">Retry</button>
        </div>
    {{/if}}
{{/if}}

{{#if config.hideComponents}}
    <h3
        class="content-publication-title"
        role="{{hasTapCoverAction}}"
    >
        <span>{{content.publicationName}}</span>
    </h3>
{{/if}}

{{#if config.hideComponents.title}}
    {{#if contentPath}}
        <a href="{{contentPath}}">
            <h3
                class="content-title"
                aria-label="{{content.name}}"
            >{{content.name}}</h3>
        </a>
    {{else}}
        <h3
            class="content-title"
            aria-label="{{content.name}}"
            role="{{hasTapContentAction}}"
        >
            <span>{{content.name}}</span>
        </h3>
    {{/if}}
{{/if}}

{{#if isDownloadFinished}}
    <i class="icon icon-check-bg"></i>
{{/if}}

{{#if content.publicationDate}}
    <div class="content-pub-date">
        {{content.publicationDate}}
    </div>
{{/if}}

{{#if content.description}}
    {{#if contentPath}}
        <a
            href="{{contentPath}}"
            class="content-description"
            aria-label="{{content.name}}"
        >{{{content.description}}}</a>
    {{else}}
        <div
            role="{{hasTapContentAction}}"
            class="content-description"
            aria-label="{{content.name}}"
        >{{{content.description}}}</div>
    {{/if}}
    <span class="content-description-expand-toggle">
        <span>Show more</span>
        <i class="icon icon-arrow-down"></i>
    </span>
{{/if}}

{{#if config.hideComponents}}
    <div class="content-properties">
        {{#each visibleProperties}}
            <div
                class="content-property content-property-{{this.key}} content-property-{{this.key}}-{{this.value}}"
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
    <div class="content-categories">
        {{#each displayedCategories}}
            <div
                class="content-category content-category-{{this.id}}"
            >
                <span>{{this.name}}</span>
                <i class="icon icon-{{this.id}}"></i>
            </div>
        {{/each}}
    </div>
{{/if}}

{{#if config.hideComponents}}
    <div class="content-tags">
        {{#each tags}}
            <div class="content-tag content-tag-{{this}}">
                <span>{{this}}</span>
                <i class="icon icon-{{this}}"></i>
            </div>
        {{/each}}
    </div>
{{/if}}

{{#each customMessages}}
    <div class="content-custom-message {{this.class}}">{{{this.text}}}</div>
{{/each}}

{{#if config.sharing}}
    <button
        class="icon icon-share"
        aria-label="share"
    ></button>
{{/if}}

{{#if config.bookmark}}
    <button
        class="icon {{#if bookmark}}icon-bookmark-active{{else}}icon-bookmark{{/if}}"
        aria-label="Bookmark: {{content.name}}"
    ></button>
{{/if}}

{{#if locked}}
    <button class="button-read action-button">
        <span>Read</span>
        {{#if openLoading}}
            <div class="pxp-spinner button-spinner"></div>
        {{/if}}
    </button>
{{else}}
    {{#if hasPreview}}
        <button class="button-preview action-button">
            <span>Preview</span>
            {{#if previewLoading}}
                <div class="pxp-spinner button-spinner"></div>
            {{/if}}
        </button>
    {{/if}}
{{/if}}

{{#if downloadOptions}}
    {{#if installState.downloading}}
        {{#if isDownloadCancelable}}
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

    {{#if isDownloadDeletable}}
        <button class="button-delete action-button">
            <span>Delete</span>
            {{#if deleteLoading}}
                <div class="pxp-spinner button-spinner"></div>
            {{/if}}
        </button>
    {{/if}}

    {{#if isDownloadable}}
        <button class="button-state action-button {{#if installState.downloading}}button-state-downloading{{/if}}">
            <span>{{installState.label}}</span>
            {{#if deleteLoading}}
                <div class="pxp-spinner button-spinner"></div>
            {{/if}}
            {{#if isDownloadInProgress}}
                <div class="pxp-progress"></div>
                <p class="progress-percentage">{{installState.progress}}%</p>
            {{/if}}
        </button>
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

{{#if isDownloadInProgress}}
    <div
        class="pxp-progress content-state"
        data-type="{{getProgressType}}"
    ></div>
{{/if}}

{{#unless locked}}
    {{#if showDownloadIcon}}
        <button
            class="icon icon-download-circle"
            aria-label="download"
        ></button>
    {{/if}}
{{/unless}}

{{#if showDeleteIcon}}
    <button
        class="icon icon-delete"
        aria-label="delete"
    ></button>
{{/if}}

{{#if downloadLoading}}
    <div class="pxp-spinner button-spinner content-state"></div>
{{/if}}