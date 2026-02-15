{{#if computedConfig.leftButton}}
    {{#if showBackButton}}
        <button
            class="icon icon-menu"
            aria-label="menu"
        ></button>
    {{else}}
        <button
            class="icon icon-arrow-left"
            aria-label="back"
        ></button>
    {{/if}}
{{/if}}
{{#if navigationAllowed}}
    <button
        style="pointer-events: none"
        aria-hidden="true"
    ></button>
{{/if}}
<div class="app-bar-content">
    {{#if computedConfig.logo}}
        {{#if anchorFeatureEnabled}}
            <a
                href="{{anchorPath}}"
                class="logo"
                aria-label="Logo"
            ></a>
        {{else}}
            <div
                class="logo"
            ></div>
        {{/if}}
    {{/if}}
    {{#if computedConfig.title}}
        <div
            class="title"
        ></div>
    {{/if}}
</div>

{{#if computedContent}}
    <!-- for loop --> (item of [contentTrackingKey()]; track item) {
        
{{/if}}
{{#if domHelper.leanDom}}
    <div class="storefront-button"></div>
{{/if}}
{{#if domHelper.leanDom}}
    <div
        class="pxp-button"
    ></div>
{{/if}}
{{#if rightButton}}
    <button style="pointer-events: none; display: none"></button>
{{/if}}
{{#if navigationAllowed}}
    <button
        class="icon icon-close"
        aria-label="close"
    ></button>
{{/if}}