{{#if bookmark}}
    <div
        class="bookmark-image"
    >
        {{#if domHelper.leanDom}}
            <div
                class="pxp-image"
                src="{{bookmark.thumbnailURL}}"
            ></div>
        {{else}}
            <div class="storefront-image"
                src="{{bookmark.thumbnailURL}}"
            ></div>
        {{/if}}
    </div>
    <div class="bookmark-data">
        {{#if bookmarkTitle}}
            <h3
                class="bookmark-title"
            ></h3>
        {{/if}}
        <div
            class="bookmark-creation-date"
        ></div>
        {{#if pageLabel}}
            <div
                class="bookmark-page-label"
            ></div>
        {{/if}}
        <div class="bookmark-actions">
            <i
                class="icon icon-bookmark-active"
            ></i>
        </div>
    </div>
{{/if}}