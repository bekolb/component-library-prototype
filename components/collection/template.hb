{{#if config}}
    <div class="pxp-base-swiper">
        {{#if collection}}
            {{#each collection}}
                <div class="pxp-swiper-slide">
                    {{#if thumbnails}}
                        <div class="pxp-image" data-src="{{thumbnails.default}}"></div>
                    {{/if}}
                    {{#if name}}<div class="collection-item-name">{{name}}</div>{{/if}}
                </div>
            {{/each}}
        {{/if}}
    </div>
{{/if}}
