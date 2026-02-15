<div>
    {{#each config.entries}}
        <div
            tabindex="0"
            class="tab-navigation-entry{{#if active}} active{{/if}}"
        >
            <span>{{text}}</span>
        </div>
    {{/each}}
</div>
