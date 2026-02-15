{{#if content}}
    {{#if contentPath}}
        {{#if config.hideComponents.cover}}
            <a
                href="{{contentPath}}"
                class="content-image"
                [attr.aria-label]="content?.name"
            >
                
            </a>
        {{/if}}

        {{#if config.hideComponents.allData}}
            
                
            
        {{/if}}
    {{else}}
        {{#if config.hideComponents.cover}}
            <div
                class="content-image"
                role="{{hasTapCoverAction}}"
                [attr.aria-label]="content?.name"
            >
                
            </div>
        {{/if}}
        {{#if config.hideComponents.allData}}
            
                
            
        {{/if}}
    {{/if}}
{{else}}
    <div class="content-image">
        
            <div
                class="pxp-image"
            ></div>
        
    </div>
    
        <!-- eslint-disable-next-line @angular-eslint/template/elements-content -->
        <h3 class="content-title"></h3>
        <div class="content-description"></div>
    

    {{#if dataSourceError}}
        <div class="content-error">
            <span
                storefrontTranslate="CONTENT_ERROR"
            ></span>
            <button
                class="action-button"
                storefrontTranslate="CONTENT_ERROR_BUTTON"
            ></button>
        </div>
    {{/if}}
{{/if}}


    
        <div
            class="pxp-image"
            src="{{content.thumbnails.default}}"
        ></div>
    
    {{#if coverLoading}}
        
            <div class="pxp-spinner"></div>
        
    {{/if}}

    {{#if showUpdateBehavior}}
        <div class="content-update-badge">
            <span storefrontTranslate="CONTENT_UPDATE_BADGE_MESSAGE"></span>
        </div>
    {{/if}}
    {{#if isDownloadInProgress}}
        
            <div
                class="pxp-progress"
                type="{{getProgressType}}"
            ></div>
        
    {{/if}}



    {{#if config.hideComponents}}
        <h3
            class="content-publication-title"
            role="{{hasTapCoverAction}}"
        >
            <span
            >
            </span>
        </h3>
    {{/if}}
    {{#if config.hideComponents.title}}
        
            {{#if contentPath}}
                <a
                    href="{{contentPath}}"
                >
                    <h3
                        class="content-title"
                        [attr.aria-label]="content?.name"
                    ></h3>
                </a>
            {{else}}
                <h3
                    class="content-title"
                    [attr.aria-label]="content?.name"
                    role="{{hasTapContentAction}}"
                >
                    <span
                    ></span>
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
                    storefrontCheckOverflowTarget="self"
                    [attr.aria-label]="content.name"
                ></a>
            {{else}}
                <div
                    role="{{hasTapContentAction}}"
                    class="content-description"
                    storefrontCheckOverflowTarget="self"
                    [attr.aria-label]="content.name"
                ></div>
            {{/if}}
        
        <span
            class="content-description-expand-toggle"
        >
            <span
            ></span>
            <i class="icon icon-arrow-down"></i>
        </span>
    {{/if}}

    {{#if config.hideComponents}}
        <div class="content-properties">
            <!-- for --> (property of visibleProperties; track trackByProperty($index, property)) {
                <div
                    class="content-property content-property-{{property.key}} content-property-{{property.key}}-{{property.value}}"
                >
                    <span>{{property.value}}</span>
                    <i
                        class="icon icon-{{property.key}} icon-{{property.value}} icon-{{property.key}}-{{property.value}}"
                    ></i>
                </div>
        </div>
    {{/if}}

    <!-- if --> (
        (!config.displayCategories || config.displayCategories.mode !== 'NOTHING') &&
        (!config.hideComponents || !config.hideComponents.categories)
    ) {
        <div class="content-categories">
            {{#each displayedCategories}}
                <div
                    class="content-category content-category-{{category.id}}"
                    purpleColorize="accent"
                    purpleColorizeProps="background-color"
                >
                    <span></span>
                    <i class="icon icon-{{category.id}}"></i>
                </div>
            {{/each}}
        </div>

    {{#if config.hideComponents}}
        <div class="content-tags">
            <!-- for --> (tag of tags; track trackByTag($index, tag)) {
                <div class="content-tag content-tag-{{tag}}">
                    <span>{{tag}}</span>
                    <i class="icon icon-{{tag}}"></i>
                </div>
        </div>
    {{/if}}

    <!-- for --> (message of customMessages; track trackByMessage($index, message)) {
        <div
            class="content-custom-message {{message.class}}"
        ></div>

    
        
        {{#if installState}}
            
        {{/if}}
    



    {{#if config.sharing}}
        <button
            class="icon icon-share"
            aria-label="share"
        ></button>
    {{/if}}

    {{#if config.bookmark}}
        <button
            [attr.aria-label]="'Bookmark: ' + content.name"
        ></button>
    {{/if}}

    {{#if locked}}
        <button
            class="button-read action-button"
        >
            <span storefrontTranslate="CONTENT_ACTION_READ"></span>
            {{#if openLoading}}
                
                    <div class="pxp-spinner button-spinner"></div>
                
            {{/if}}
        </button>
    {{else if hasPreview}}
        <button
            class="button-preview action-button"
        >
            <span storefrontTranslate="CONTENT_ACTION_PREVIEW"></span>
            {{#if previewLoading}}
                
                    <div class="pxp-spinner button-spinner"></div>
                
            {{/if}}
        </button>
    {{/if}}

    {{#if downloadOptions}}
        {{#if true}}
            {{#if installState.downloading}}
                {{#if isDownloadCancelable}}
                    <button
                        class="button-cancel action-button"
                    >
                        <span storefrontTranslate="CONTENT_ACTION_CANCEL"></span>
                        {{#if deleteLoading}}
                            
                                <div class="pxp-spinner button-spinner"></div>
                            
                        {{/if}}
                    </button>
                {{/if}}
            {{/if}}

            {{#if installState.downloading}}
                <button
                    class="button-download action-button"
                >
                    <span storefrontTranslate="ISSUE_ACTION_DOWNLOAD"></span>
                    {{#if downloadLoading}}
                        
                            <div class="pxp-spinner button-spinner"></div>
                        
                    {{/if}}
                </button>
            {{/if}}

            {{#if isDownloadDeletable}}
                <button
                    class="button-delete action-button"
                >
                    <span storefrontTranslate="ISSUE_ACTION_DELETE"></span>
                    {{#if deleteLoading}}
                        
                            <div class="pxp-spinner button-spinner"></div>
                        
                    {{/if}}
                </button>
            {{/if}}
        {{/if}}

        {{#if true}}
            {{#if isDownloadable}}
                <button
                    class="button-state action-button {{installState.downloading  'button-state-downloading' : ''}}  {{deleteLoading}}"
                >
                    <span></span>
                    {{#if deleteLoading}}
                        
                            <div class="pxp-spinner button-spinner"></div>
                        
                    {{/if}}
                    {{#if isDownloadInProgress}}
                        
                            <div class="pxp-progress"></div>
                        
                    {{/if}}
                    {{#if isDownloadInProgress}}
                        <p class="progress-percentage">{{installState.progress}}%</p>
                    {{/if}}
                </button>
            {{/if}}
        {{/if}}
    {{/if}}

    {{#if purchaseOptions}}
        {{#if purchaseOptions.purchase}}
            <button
                class="button-purchase action-button"
            >
                {{#if visible}}
                    <span storefrontTranslate="CONTENT_ACTION_PURCHASE_LOADING"></span>
                {{/if}}
                {{#if visible}}
                    <span storefrontTranslate="CONTENT_ACTION_PURCHASE_UNAVAILABLE"></span>
                {{/if}}
                {{#if price}}
                    <span
                        storefrontTranslate="CONTENT_ACTION_PURCHASE"
                    ></span>
                {{/if}}
                {{#if purchaseLoading}}
                    
                        <div class="pxp-spinner button-spinner"></div>
                    
                {{/if}}
            </button>
        {{/if}}

        {{#if purchaseOptions.subscribe}}
            <button
                class="button-subscribe action-button"
                storefrontTranslate="CONTENT_ACTION_SUBSCRIBE"
            ></button>
        {{/if}}

        {{#if loggedIn}}
            <button
                class="button-login action-button"
                storefrontTranslate="CONTENT_ACTION_LOGIN"
            ></button>
        {{/if}}

        {{#if purchaseOptions.coupon}}
            <button
                class="button-coupon action-button"
                storefrontTranslate="CONTENT_ACTION_COUPON"
            ></button>
        {{/if}}
    {{/if}}

    <!-- for --> (button of customButtons; track trackByButton($index, button)) {
        
            <div
                class="pxp-button button-custom"
            ></div>
        



    {{#if isDownloadInProgress}}
        
            <div
                class="pxp-progress content-state"
                type="{{getProgressType}}"
            ></div>
        
    {{/if}}

    {{#if locked}}
        <button
            class="icon icon-download-circle"
            aria-label="download"
        ></button>
    {{/if}}

    <!-- if --> (isDownloadDeletable() || isDownloadCancelable()) {
        <button
            class="icon icon-delete"
            aria-label="delete"
        ></button>

    {{#if downloadLoading}}
        
            <div class="pxp-spinner button-spinner content-state"></div>
        
    {{/if}}