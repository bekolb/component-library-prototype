{{#if config.navButtons}}
    <div class="swiper-button swiper-button-prev icon icon-arrow-left" tabindex="0"></div>
    <div class="swiper-button swiper-button-next icon icon-arrow-right" tabindex="0"></div>
{{/if}}
<div class="swiper-container">
    <div class="swiper-wrapper">
        {{#each slides}}
            <div class="swiper-slide">
                {{#if thumbnails}}
                    <div class="pxp-image" data-src="{{thumbnails.default}}"></div>
                {{/if}}
            </div>
        {{/each}}
    </div>
    {{#if config.pagination}}
        <div class="swiper-pagination-wrapper">
            <div class="swiper-pagination"></div>
        </div>
    {{/if}}
</div>
