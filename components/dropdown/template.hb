{{#if entries}}
    {{#if selection}}
        <button class="selected-entry" aria-haspopup="listbox">
            <span>{{selection.name}}</span>
            <i class="icon icon-arrow-down"></i>
        </button>
    {{/if}}
    <div class="dropdown-entries" role="listbox">
        {{#if config.reset}}
            <div class="dropdown-entry dropdown-entry-reset" role="option" tabindex="0">{{resetEntry.name}}</div>
        {{/if}}
        {{#each staticEntries}}
            <div class="dropdown-entry dropdown-entry-static" role="option" tabindex="0">{{name}}</div>
        {{/each}}
        {{#each entries}}
            <div class="dropdown-entry" role="option" tabindex="0">{{name}}</div>
        {{/each}}
    </div>
    <div class="dropdown-backface"></div>
{{/if}}
