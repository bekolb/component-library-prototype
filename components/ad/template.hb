{{#if ad}}
    {{#if ad.providerConfig}}
        {{#if (eq ad.providerConfig.type "HTML")}}
            {{#if iframeUrl}}
                <iframe src="{{iframeUrl}}" title="ad"></iframe>
            {{/if}}
        {{else}}
            <a href="{{href}}" target="{{target}}">
                {{#if imageSrc}}
                    <div class="pxp-image" data-src="{{imageSrc}}"></div>
                {{/if}}
            </a>
            {{#if stickyImageSrc}}
                <a href="{{href}}" target="{{target}}" class="ad-sticky">
                    <div class="pxp-image" data-src="{{stickyImageSrc}}"></div>
                </a>
            {{/if}}
        {{/if}}
    {{/if}}
{{/if}}
