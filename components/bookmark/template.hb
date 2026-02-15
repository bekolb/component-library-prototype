{{#if bookmark}}
    <div class="bookmark-image">
        <div
            class="pxp-image"
            data-src="{{bookmark.thumbnailURL}}"
        ></div>
    </div>
    <div class="bookmark-data">
        {{#if bookmarkTitle}}
            <h3 class="bookmark-title">{{bookmarkTitle}}</h3>
        {{/if}}
        <div class="bookmark-creation-date">{{bookmark.creationDate}}</div>
        {{#if pageLabel}}
            <div class="bookmark-page-label">{{pageLabel}}</div>
        {{/if}}
        <div class="bookmark-actions">
            <i class="icon icon-bookmark-active"></i>
        </div>
    </div>
{{/if}}