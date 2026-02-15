<div class="search-field-container">
    {{#if config.label}}
        <label>
            {{config.label}}
            <input
                type="search"
                placeholder="{{getPlaceholder}}"
            />
        </label>
    {{else}}
        <input
            type="search"
            placeholder="{{getPlaceholder}}"
        />
    {{/if}}

    {{#if suggestions}}
        <div class="search-field-suggestions">
            {{#each suggestions}}
                <div class="search-field-suggestion">
                    {{this}}
                </div>
            {{/each}}
        </div>
    {{/if}}
    <div class="search-field-buttons">
        <button
            class="icon icon-search search-btn"
            aria-label="search"
        ></button>
        <button
            class="icon icon-delete reset-btn"
            aria-label="reset"
        ></button>
    </div>
</div>