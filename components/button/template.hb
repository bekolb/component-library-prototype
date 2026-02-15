{{#if shouldDisplayAnchorTag}}
    <a
        href="{{anchorPath}}"
    >
        
    </a>
{{else}}
    <button
    >
        
    </button>
{{/if}}


    {{#if processingAction}}
        
            <div class="pxp-spinner button-spinner"></div>
        
    {{/if}}

    {{#if iconLeft}}
        
            <div
                class="button-icon button-icon-left"
            >
                <img
                    src="{{iconLeft.url}}"
                    alt=""
                />
            </div>
        
    {{/if}}

    <span
    ></span>

    {{#if iconRight}}
        
            <div
                class="button-icon button-icon-right"
            >
                <img
                    src="{{iconRight.url}}"
                    alt=""
                />
            </div>
        
    {{/if}}