{{#if config}}
    <div class="toolbar">
        {{#each actions}}
            <div class="toolbar-action">
                {{#if href}}
                    <a href="{{href}}">
                        <div class="toolbar-icon icon toolbar-icon-{{type}}{{#if isActive}} is-active{{/if}}">
                            {{#if content}}<span>{{content}}</span>{{/if}}
                            {{#if activeIconUrl}}
                                <img src="{{#if isActive}}{{activeIconUrl}}{{else}}{{iconUrl}}{{/if}}" alt="toolbar-action-icon" />
                            {{/if}}
                        </div>
                    </a>
                {{else}}
                    <div class="toolbar-icon icon toolbar-icon-{{type}}{{#if isActive}} is-active{{/if}}">
                        {{#if content}}<span>{{content}}</span>{{/if}}
                    </div>
                {{/if}}
            </div>
        {{/each}}
    </div>
    {{#if tocOpened}}
        <div class="pxp-toc"></div>
    {{/if}}
{{/if}}
