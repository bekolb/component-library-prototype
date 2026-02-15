{{#if catalogContent}}
    <div
        class="pxp-image"
        data-src="{{url}}"
    ></div>
    {{#unless config.hideCaption}}
        <figcaption>
            {{#if caption}}<span class="caption">{{caption}}</span>{{/if}}
            {{#if credit}}<span class="credit">{{credit}}</span>{{/if}}
        </figcaption>
    {{/unless}}
{{/if}}
