{{#if baseConfig}}
    <div class="mat-toolbar">
        <!-- for loop --> (action of actions | impureFilter: notNullfilter; track trackToolbarAction($index, action)) {
            <div
            >
                {{#if true}}
                    <a
                    >
                        <div
                        >
                            {{#if action.content}}
                                <span></span>
                            {{/if}}
                            {{#if action.activeIconUrl}}
                                <img
                                    src="{{action}}"
                                    alt="download-icon"
                                />
                            {{/if}}
                        </div>
                    </a>
                    <div class="mat-menu">
                        <a
                            href="{{action.href}}"
                        >
                            <div>
                                {{#if action.content}}
                                    <span></span>
                                {{/if}}
                            </div>
                        </a>
                        <!-- for loop --> (link of downloadService.getSingleDownloadLink(); track $index) {
                            <a
                                href="{{link}}"
                            >
                                <div>
                                    <span></span>
                                </div>
                            </a>
                    </div>
                {{else}}
                    <a href="{{action.href}}">
                        <div
                        >
                            {{#if action.content}}
                                <span></span>
                            {{/if}}
                            {{#if action.activeIconUrl}}
                                <img
                                    src="{{action}}"
                                    alt="toolbar-action-icon"
                                />
                            {{/if}}
                        </div>
                    </a>
                {{/if}}
            </div>
    </div>
{{/if}}

{{#if domHelper.leanDom}}
    {{#if tocOpened}}
        <div
            class="pxp-toc"
        ></div>
    {{/if}}
{{else}}
    {{#if tocOpened}}
        <div class="storefront-toc"></div>
    {{/if}}
{{/if}}