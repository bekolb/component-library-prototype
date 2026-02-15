{{#if issue}}
    {{#if issuePath}}
        {{#if config.hideComponents}}
            <a
                href="{{issuePath}}"
                class="issue-image"
                [attr.aria-label]="issue?.name"
            >
                
            </a>
        {{/if}}

        {{#if config.hideComponents}}
            <a
                href="{{issuePath}}"
                class="issue-data"
            >
                
            </a>
        {{/if}}
    {{else}}
        {{#if config.hideComponents}}
            <div
                class="issue-image"
                role="{{hasTapCoverAction}}"
            >
                
            </div>
        {{/if}}

        {{#if config.hideComponents}}
            <div
                class="issue-data"
                role="{{hasTapIssueAction}}"
            >
                
            </div>
        {{/if}}
    {{/if}}
{{else}}
    <div class="issue-image">
        <div class="pxp-image"></div>
    </div>
    <div class="issue-data">
        <!-- eslint-disable-next-line @angular-eslint/template/elements-content -->
        <h3 class="issue-title"></h3>
        <div class="issue-description"></div>
    </div>

    {{#if dataSourceError}}
        <div class="issue-error">
            <span
                storefrontTranslate="ISSUE_ERROR"
            ></span>
            <button
                class="action-button"
                storefrontTranslate="ISSUE_ERROR_BUTTON"
                mat-ripple
            ></button>
        </div>
    {{/if}}
{{/if}}


    
        <div
            class="pxp-image"
            src="{{issue.thumbnails.default}}"
        ></div>
    
    {{#if coverLoading}}
        <div class="pxp-spinner"></div>
    {{/if}}
    {{#if showUpdateBehavior}}
        <div class="issue-update-badge">
            <span storefrontTranslate="ISSUE_UPDATE_BADGE_MESSAGE"></span>
        </div>
    {{/if}}
    {{#if showProgress}}
        <div class="pxp-progress"
            type="{{getProgressType}}"
        ></div>
    {{/if}}



    {{#if config.hideComponents}}
        <h3 class="issue-publication-title">
            <span
            ></span>
        </h3>
    {{/if}}
    {{#if config.hideComponents}}
        <h3
            class="issue-title"
            [attr.aria-label]="issue?.name"
        >
            <span
            ></span>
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
        <div
            class="issue-description"
            storefrontCheckOverflowTarget="self"
        ></div>
        <span
            class="issue-description-expand-toggle"
        >
            <span
            ></span>
            <i class="icon icon-arrow-down"></i>
        </span>
    {{/if}}
    {{#if config.hideComponents}}
        <div class="issue-properties">
            <!-- for --> (property of visibleProperties; track trackByProperty($index, property)) {
                <div
                    class="issue-property issue-property-{{property.key}} issue-property-{{property.key}}-{{property.value}}"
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
        <div class="issue-categories">
            <!-- for --> (category of displayedCategories || []; track trackByCategory($index, category)) {
                <div
                    class="issue-category issue-category-{{category.id}}"
                    purpleColorize="accent"
                    purpleColorizeProps="background-color"
                >
                    <span>{{category.name}}</span>
                    <i class="icon icon-{{category.id}}"></i>
                </div>
        </div>
    {{#if config.hideComponents}}
        <div class="issue-tags">
            <!-- for --> (tag of tags; track trackByTag($index, tag)) {
                <div class="issue-tag issue-tag-{{tag}}">
                    <span>{{tag}}</span>
                    <i class="icon icon-{{tag}}"></i>
                </div>
        </div>
    {{/if}}
    <!-- for --> (message of customMessages; track trackByMessage($index, message)) {
        <div
            class="issue-custom-message {{message.class}}"
        ></div>

    <div class="issue-actions">
        
    </div>

    {{#if installState}}
        <div class="issue-state">
            {{#if showProgress}}
                <div class="pxp-progress"
                    type="{{getProgressType}}"
                ></div>
            {{/if}}
            {{#if locked}}
                <button
                    class="icon icon-download-circle"
                    aria-label="download"
                    mat-ripple
                ></button>
            {{/if}}
            <!-- if --> (showDelete() || showCancel()) {
                <button
                    class="icon icon-delete"
                    aria-label="delete"
                    mat-ripple
                ></button>
            {{#if downloadLoading}}
                <div class="pxp-spinner" class="button-spinner"></div>
            {{/if}}
        </div>
    {{/if}}



    {{#if config.sharing}}
        <button
            class="icon icon-share"
            mat-ripple
            aria-label="share"
        ></button>
    {{/if}}

    {{#if config.bookmark}}
        <button
            class="icon {{bookmark  'icon-bookmark-active' : 'icon-bookmark'}}"
            mat-ripple
            [attr.aria-label]="'Bookmark: ' + issue.name"
        ></button>
    {{/if}}

    {{#if installState}}
        {{#if locked}}
            <button
                class="button-read action-button"
                mat-ripple
            >
                <span storefrontTranslate="ISSUE_ACTION_READ"></span>
                {{#if openLoading}}
                    <div class="pxp-spinner" class="button-spinner"></div>
                {{/if}}
            </button>
        {{/if}}
        {{#if locked}}
            <button
                class="button-preview action-button"
                mat-ripple
            >
                <span storefrontTranslate="ISSUE_ACTION_PREVIEW"></span>
                {{#if previewLoading}}
                    <div class="pxp-spinner" class="button-spinner"></div>
                {{/if}}
            </button>
        {{/if}}

        {{#if downloadOptions}}
            {{#if true}}
                {{#if installState.downloading}}
                    {{#if showCancel}}
                        <button
                            class="button-cancel action-button"
                            mat-ripple
                        >
                            <span storefrontTranslate="ISSUE_ACTION_CANCEL"></span>
                            {{#if deleteLoading}}
                                <div class="pxp-spinner" class="button-spinner"></div>
                            {{/if}}
                        </button>
                    {{/if}}
                {{/if}}

                {{#if installState.downloading}}
                    <button
                        class="button-download action-button"
                        mat-ripple
                    >
                        <span storefrontTranslate="ISSUE_ACTION_DOWNLOAD"></span>
                        {{#if downloadLoading}}
                            <div class="pxp-spinner" class="button-spinner"></div>
                        {{/if}}
                    </button>
                {{/if}}

                {{#if showDelete}}
                    <button
                        class="button-delete action-button"
                        mat-ripple
                    >
                        <span storefrontTranslate="ISSUE_ACTION_DELETE"></span>
                        {{#if deleteLoading}}
                            <div class="pxp-spinner" class="button-spinner"></div>
                        {{/if}}
                    </button>
                {{/if}}
            {{else if true}}
                {{#if installState}}
                    <button
                        class="button-state action-button {{installState.downloading  'button-state-downloading' : ''}}  {{deleteLoading}}"
                        mat-ripple
                    >
                        <span></span>
                        {{#if deleteLoading}}
                            <div class="pxp-spinner" class="button-spinner"></div>
                        {{/if}}
                        {{#if showProgress}}
                            <div class="pxp-progress"
                                type="{{getProgressType}}"
                                message=""
                            ></div>
                            <p class="progress-percentage">{{installState.progress}}%</p>
                        {{/if}}
                    </button>
                {{/if}}
            {{/if}}
        {{/if}}
    {{/if}}

    {{#if purchaseOptions}}
        {{#if purchaseOptions.purchase}}
            <button
                class="button-purchase action-button"
                mat-ripple
            >
                {{#if visible}}
                    <span storefrontTranslate="ISSUE_ACTION_PURCHASE_LOADING"></span>
                {{else if visible}}
                    <span storefrontTranslate="ISSUE_ACTION_PURCHASE_UNAVAILABLE"></span>
                {{else if price}}
                    <span
                        storefrontTranslate="ISSUE_ACTION_PURCHASE"
                    ></span>
                {{/if}}
                {{#if purchaseLoading}}
                    <div class="pxp-spinner" class="button-spinner"></div>
                {{/if}}
            </button>
        {{/if}}
        {{#if purchaseOptions.subscribe}}
            <button
                class="button-subscribe action-button"
                mat-ripple
                storefrontTranslate="ISSUE_ACTION_SUBSCRIBE"
            ></button>
        {{/if}}
        {{#if loggedIn}}
            <button
                class="button-login action-button"
                mat-ripple
                storefrontTranslate="ISSUE_ACTION_LOGIN"
            ></button>
        {{/if}}
        {{#if purchaseOptions.coupon}}
            <button
                class="button-coupon action-button"
                mat-ripple
                storefrontTranslate="ISSUE_ACTION_COUPON"
            ></button>
        {{/if}}
    {{/if}}

    <!-- for --> (button of customButtons; track trackByButton($index, button)) {
        
            <div
                class="pxp-button button-custom"
            ></div>
        