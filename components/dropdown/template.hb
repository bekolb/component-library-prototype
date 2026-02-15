{{#if entries}}
    {{#if selection}}
        <button
            class="selected-entry"
            aria-haspopup="listbox"
            [attr.aria-expanded]="isOpen"
            [attr.aria-controls]="listboxId"
        >
            <span></span>
            <i class="icon icon-arrow-down"></i>
        </button>
    {{/if}}
    {{#if config}}
        <!-- Listbox delegates focus to option elements, keydown handler processes events from focused options -->
        <!-- eslint-disable-next-line @angular-eslint/template/interactive-supports-focus -->
        <div
            id="{{listboxId}}"
            class="dropdown-entries"
            role="listbox"
        >
            {{#if config.reset}}
                <div
                    class="dropdown-entry dropdown-entry-reset"
                    role="option"
                    [attr.aria-selected]="isSelected(resetEntry)"
                ></div>
            {{/if}}
            {{#each staticEntries}}
                <div
                    class="dropdown-entry dropdown-entry-static"
                    role="option"
                    [attr.aria-selected]="isSelected(entry)"
                ></div>
            {{/each}}
            {{#each entries}}
                <div
                    class="dropdown-entry"
                    role="option"
                    [attr.aria-selected]="isSelected(entry)"
                >
                    {{entry.name}}
                </div>
            {{/each}}
        </div>
    {{/if}}
    <!-- Backdrop is intentionally mouse-only; keyboard users use Escape key -->
    <!-- eslint-disable-next-line @angular-eslint/template/click-events-have-key-events, @angular-eslint/template/interactive-supports-focus -->
    <div
        class="dropdown-backface"
    ></div>
{{/if}}