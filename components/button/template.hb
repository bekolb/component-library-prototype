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
        {{#if domHelper.leanDom}}
            <div class="pxp-spinner button-spinner"></div>
        {{else}}
            <div class="storefront-spinner" class="button-spinner"></div>
        {{/if}}
    {{/if}}

    {{#if iconLeft}}
        {{#if anchorFeatureEnabled}}
            <a
                href="{{anchorPath}}"
                class="button-icon button-icon-left"
            >
                <img
                    src="{{iconLeft.url}}"
                    alt=""
                />
            </a>
        {{else}}
            <div
                class="button-icon button-icon-left"
            >
                <img
                    src="{{iconLeft.url}}"
                    alt=""
                />
            </div>
        {{/if}}
    {{/if}}

    <span
    ></span>

    {{#if iconRight}}
        {{#if anchorFeatureEnabled}}
            <a
                href="{{anchorPath}}"
                class="button-icon button-icon-right"
            >
                <img
                    src="{{iconRight.url}}"
                    alt=""
                />
            </a>
        {{else}}
            <div
                class="button-icon button-icon-right"
            >
                <img
                    src="{{iconRight.url}}"
                    alt=""
                />
            </div>
        {{/if}}
    {{/if}}