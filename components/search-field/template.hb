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

    {{#if getSuggestions}}
        <div class="search-field-suggestions">
            <!-- for loop --> (suggestion of getSuggestions(); track suggestion) {
                <div
                    class="search-field-suggestion"
                >
                    {{suggestion}}
                </div>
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