{{#if searchResultContent}}
    <a class="issue-image" href="{{contentPath}}">
        <div class="pxp-image" data-src="{{searchResultContent.thumbnails.default}}"></div>
    </a>
    <div class="issue-data">
        <h3 class="issue-title">{{searchResultContent.name}}</h3>
        {{#if visibleProperties}}
            <div class="issue-properties">
                {{#each visibleProperties}}
                    <div class="issue-property issue-property-{{key}}">
                        <span>{{value}}</span>
                    </div>
                {{/each}}
            </div>
        {{/if}}
        {{#if currentPageHits}}
            <div class="issue-page-hits">
                {{#each currentPageHits}}
                    <div class="issue-page-hit" tabindex="0">
                        {{#if excerpt}}
                            <div class="issue-page-hit-excerpt">{{excerpt}}</div>
                        {{/if}}
                        {{#if pageLabel}}
                            <div class="issue-page-hit-page-label">{{pageLabel}}</div>
                        {{/if}}
                    </div>
                {{/each}}
            </div>
        {{/if}}
    </div>
{{else}}
    <div class="issue-image">
        <div class="pxp-image"></div>
    </div>
    <div class="issue-data">
        <h3 class="issue-title"></h3>
        <div class="issue-page-hits"></div>
    </div>
{{/if}}
