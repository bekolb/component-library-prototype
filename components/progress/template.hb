<!-- switch --> (type()) {
    e ('RADIAL') {
        <div class="background-circle"></div>
        <div
            class="loader"
        >
            <div class="circle"></div>
        </div>
        {{#if showBorder}}
            <div class="border-circle"></div>
        {{/if}}
    e ('BAR') {
        <div class="bar">
            <div
                class="bar-indicator"
            ></div>
            <div
                class="bar-message"
            ></div>
        </div>
    e ('NUMERIC') {
        
            <div
                class="pxp-spinner progress-spinner"
                type="segments"
            ></div>
        
        {{#if showBorder}}
            <div class="border-circle"></div>
        {{/if}}
        <div class="bar-progress">%</div>
        <i class="icon icon-delete"></i>