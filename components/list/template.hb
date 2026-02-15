@let tag = domHelper.leanDom ? baseConfig().tag : 'div';
{{#if (eq tag "a")}}
        <a
            class="list-content"
            href="{{tapListUrl}}"
            role="{{role}}"
        >
            
        </a>
    {{else if (eq tag "button")}}
        <button
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </button>
    {{else if (eq tag "dialog")}}
        <dialog
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </dialog>
    {{else if (eq tag "h1")}}
        <h1
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </h1>
    {{else if (eq tag "h2")}}
        <h2
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </h2>
    {{else if (eq tag "h3")}}
        <h3
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </h3>
    {{else if (eq tag "h4")}}
        <h4
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </h4>
    {{else if (eq tag "h5")}}
        <h5
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </h5>
    {{else if (eq tag "h6")}}
        <h6
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </h6>
    {{else if (eq tag "label")}}
        <!-- eslint-disable-next-line @angular-eslint/template/label-has-associated-control -->
        <label
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </label>
    {{else if (eq tag "li")}}
        <li
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </li>
    {{else if (eq tag "ol")}}
        <ol
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </ol>
    {{else if (eq tag "p")}}
        <p
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </p>
    {{else if (eq tag "span")}}
        <span
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </span>
    {{else if (eq tag "ul")}}
        <ul
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </ul>
    {{else if (eq tag "article")}}
        <article
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </article>
    {{else if (eq tag "aside")}}
        <aside
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </aside>
    {{else if (eq tag "details")}}
        <details
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </details>
    {{else if (eq tag "figcaption")}}
        <figcaption
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </figcaption>
    {{else if (eq tag "figure")}}
        <figure
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </figure>
    {{else if (eq tag "footer")}}
        <footer
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </footer>
    {{else if (eq tag "header")}}
        <header
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </header>
    {{else if (eq tag "main")}}
        <main
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </main>
    {{else if (eq tag "mark")}}
        <mark
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </mark>
    {{else if (eq tag "nav")}}
        <nav
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </nav>
    {{else if (eq tag "section")}}
        <section
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </section>
    {{else if (eq tag "summary")}}
        <summary
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </summary>
    {{else if (eq tag "time")}}
        <time
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </time>
    {{else}}
        <div
            class="list-content"
            [attr.data-href]="tapListUrl()"
            role="{{role}}"
        >
            
        </div>
    {{/if}}

    {{#if (eq this.template "group")}}
            <!-- for --> (group of slicedGroups; track trackBySlicedData($index, group); let groupIndex = $index) {
                <div
                    class="list-group"
                >
                    {{#if config}}
                        
                    {{/if}}

                    {{#if slicedGroupData}}
                        <div
                            class="list-group-entries"
                            template="{{config.groupTemplate}}"
                            [attr.data-group-index]="groupIndex"
                        >
                            <div
                                class="list-content"
                            >
                                <!-- for --> (
                                    entry of slicedGroupData[group];
                                    track trackBySlicedData($index, entry);
                                    let entryIndex = $index
                                ) {
                                    
                            </div>
                        </div>
                    {{/if}}
                    <div class="list-group-actions">
                        {{#if showGroupedEntriesExpandToggle}}
                            <div
                                class="action-button list-grouped-entries-expand-toggle"
                            >
                                <span
                                ></span>
                                <i class="icon icon-arrow-down"></i>
                            </div>
                        {{/if}}
                    </div>
                </div>
        {{else}}
            
        {{/if}}

    {{#if true}}
        <div
            class="list-position-indicator"
        ></div>
    {{/if}}

    {{#if this.error}}
        <div
            class="list-no-results"
        ></div>
    {{/if}}

    {{#if this.error}}
        <div class="list-error">
            <span
            ></span>
            <button
                class="action-button"
            ></button>
        </div>
    {{/if}}

<div class="list-actions">
    {{#if showEntriesExpandToggle}}
        <div
            class="action-button list-entries-expand-toggle"
        >
            <span
            >
            </span>
            <i class="icon icon-arrow-down"></i>
        </div>
    {{/if}}
    @let configSelection = config?.selection;
    {{#if configSelection.confirm}}
        <button
            class="action-button list-selection-confirm"
        ></button>
    {{/if}}

    {{#if configSelection.reset}}
        <button
            class="action-button list-selection-reset"
        ></button>
    {{/if}}

    {{#if configSelection.selectAll}}
        <button
            class="action-button list-selection-select-all"
        ></button>
    {{/if}}

    {{#if configSelection.unSelectAll}}
        <button
            class="action-button list-selection-unselect-all"
        ></button>
    {{/if}}
</div>
{{#if showPaginationButton}}
    <div class="list-pagination-btns">
        <a
            href="{{generateUrlWithPageSet}}"
            type="button"
            rel="next"
            aria-label="mehr"
        >
            mehr
        </a>
    </div>
{{/if}}