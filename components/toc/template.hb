<div class="toc-header">
    <h3 class="toc-title">Table of Contents</h3>
    <button class="toc-close icon icon-close" aria-label="close" tabindex="0"></button>
</div>
<div class="toc-entries">
    {{#each entries}}
        <div class="toc-entry{{#if active}} active{{/if}}" tabindex="0">
            {{#if thumbnails}}
                <div class="pxp-image toc-entry-image" data-src="{{thumbnails.default}}"></div>
            {{/if}}
            <div class="toc-entry-data">
                {{#if label}}<span class="toc-entry-label">{{label}}</span>{{/if}}
                {{#if title}}<span class="toc-entry-title">{{title}}</span>{{/if}}
            </div>
        </div>
    {{/each}}
</div>
