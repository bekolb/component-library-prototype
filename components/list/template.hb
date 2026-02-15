<div
    class="list-content"
    data-href="{{tapListUrl}}"
    role="{{role}}"
>
    {{#if (eq template "group")}}
        {{#each slicedGroups}}
            <div class="list-group">
                {{#if ../config}}
                    <div class="list-group-header">{{{this.header}}}</div>
                {{/if}}

                {{#if ../slicedGroupData}}
                    <div
                        class="list-group-entries"
                        data-template="{{../config.groupTemplate}}"
                        data-group-index="{{@index}}"
                    >
                        <div class="list-content">
                            {{#each (lookup ../slicedGroupData this)}}
                                <div class="list-entry">{{{this.html}}}</div>
                            {{/each}}
                        </div>
                    </div>
                {{/if}}

                <div class="list-group-actions">
                    {{#if ../showGroupedEntriesExpandToggle}}
                        <div class="action-button list-grouped-entries-expand-toggle">
                            <span>Show more</span>
                            <i class="icon icon-arrow-down"></i>
                        </div>
                    {{/if}}
                </div>
            </div>
        {{/each}}
    {{else}}
        {{#each slicedData}}
            <div class="list-entry">{{{this.html}}}</div>
        {{/each}}
    {{/if}}

    {{#if showPositionIndicator}}
        <div class="list-position-indicator"></div>
    {{/if}}

    {{#if noResults}}
        <div class="list-no-results">{{{noResultsMessage}}}</div>
    {{/if}}

    {{#if error}}
        <div class="list-error">
            <span>{{error.message}}</span>
            <button class="action-button">Retry</button>
        </div>
    {{/if}}
</div>

<div class="list-actions">
    {{#if showEntriesExpandToggle}}
        <div class="action-button list-entries-expand-toggle">
            <span>Show more</span>
            <i class="icon icon-arrow-down"></i>
        </div>
    {{/if}}

    {{#if config.selection.confirm}}
        <button class="action-button list-selection-confirm">Confirm</button>
    {{/if}}

    {{#if config.selection.reset}}
        <button class="action-button list-selection-reset">Reset</button>
    {{/if}}

    {{#if config.selection.selectAll}}
        <button class="action-button list-selection-select-all">Select all</button>
    {{/if}}

    {{#if config.selection.unSelectAll}}
        <button class="action-button list-selection-unselect-all">Unselect all</button>
    {{/if}}
</div>

{{#if showPaginationButton}}
    <div class="list-pagination-btns">
        <a
            href="{{generateUrlWithPageSet}}"
            type="button"
            rel="next"
            aria-label="More"
        >
            More
        </a>
    </div>
{{/if}}