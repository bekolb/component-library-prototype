{{#if entries}}
    {{#each entries}}
        <div
            class="toggle-entry{{#if selected}} selected{{/if}}"
            tabindex="0"
        >{{name}}</div>
    {{/each}}
{{/if}}
