{{#if contentHtml}}
    <div
        id="sprylab_purple_content"
        class="entry-content purple-inner-container purple-content-body-inner"
    >{{{contentHtml}}}</div>
{{else}}
    <div class="purple-inner-container purple-content-body-inner">
        <h1 class="entry-title"></h1>
        <figure class="wp-block-image">
            <img alt="" />
            <figcaption></figcaption>
        </figure>
        <div>
            <p></p>
        </div>
    </div>
{{/if}}
{{#if isBundle}}
    <div class="swiper-actions">
        <div class="bundle-button bundle-button-prev icon icon-arrow-left" tabindex="0"></div>
        <div class="bundle-button bundle-button-next icon icon-arrow-right" tabindex="0"></div>
    </div>
{{/if}}
{{#if config.paywall}}
    <div class="paywall-container"></div>
{{/if}}
