<div
    class="swiper-container"
>
    <!-- Additional required wrapper -->
    <div
        class="swiper-wrapper"
    >
        <!-- Slides -->
        
    </div>
    <!-- If we need pagination -->
    <!-- if --> ((config || baseConfig())?.pagination) {
        <div class="swiper-pagination-wrapper">
            {{#if true}}
                <div
                    class="pagination-position-indicator"
                ></div>
            {{/if}}
            <div
                class="swiper-pagination"
            ></div>
        </div>
    <!-- If we need navigation buttons -->
</div>

<div class="swiper-container swiper-container-ghost">
    <!-- Additional required wrapper -->
    <div class="swiper-wrapper">
        <!-- Slides -->
        
    </div>
    <!-- If we need pagination -->
    <!-- if --> ((config || baseConfig())?.pagination) {
        <div class="swiper-pagination-wrapper">
            <div class="swiper-pagination"></div>
        </div>
    <!-- If we need navigation buttons -->
</div>

{{#if config.navButtons}}
    {{#if reachStart}}
        <div
            class="swiper-button swiper-button-prev icon icon-arrow-left"
        ></div>
    {{/if}}
    {{#if reachEnd}}
        <div
            class="swiper-button swiper-button-next icon icon-arrow-right"
        ></div>
    {{/if}}
{{/if}}