@switch (type()) {
    @case ('RADIAL') {
        <div class="background-circle"></div>
        <div
            class="loader"
        >
            <div class="circle"></div>
        </div>
        {{#if showBorder}}
            <div class="border-circle"></div>
        {{/if}}
    }
    @case ('BAR') {
        <div class="bar">
            <div
                class="bar-indicator"
            ></div>
            <div
                class="bar-message"
            ></div>
        </div>
    }
    @case ('NUMERIC') {
        {{#if domHelper.leanDom}}
            <div
                class="pxp-spinner progress-spinner"
                type="segments"
            ></div>
        {{else}}
            <div class="storefront-spinner"
                class="progress-spinner"
                type="segments"
            ></div>
        {{/if}}
        {{#if showBorder}}
            <div class="border-circle"></div>
        {{/if}}
        <div class="bar-progress">%</div>
        <i class="icon icon-delete"></i>
    }
}