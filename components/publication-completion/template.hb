{{#if config}}
    {{#if fallback}}
        {{#if displayedIssues}}
            <div class="publication-completion-issues stacked top-even-centered">
                
                    {{#each displayedIssues}}
                        <div
                            class="pxp-image"
                            src="{{issue.thumbnails.default}}"
                        ></div>
                    {{/each}}
                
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
        >
            <span
            ></span>
            
                {{#if purchaseLoading}}
                    <div class="pxp-spinner button-spinner"></div>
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
    
        <div class="pxp-spinner publication-completion-loading"></div>
    
{{/if}}