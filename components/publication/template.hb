{{#if (eq template "latest")}}
        <h3
            class="publication-title"
        ></h3>
        <div class="publication-issues">
            {{#if config}}
                {{#each contents}}
                    
                        {{#if isIssue}}
                            <div
                                class="pxp-content"
                            ></div>
                        {{else}}
                            <div
                                class="pxp-issue"
                            ></div>
                        {{/if}}
                    
                {{/each}}
            {{/if}}
        </div>
    {{else if (eq template "meta")}}
        <h3
            class="publication-title"
        ></h3>
        <div
            class="publication-description"
        ></div>
        {{#if publication}}
            <div class="publication-properties">
                {{#each publication.properties}}
                    <div class="publication-property {{property.key}}">
                        {{property.value}}
                    </div>
                {{/each}}
            </div>
        {{/if}}
        {{#if contentsPerYear}}
            <div
                class="publication-issues-per-year"
            ></div>
        {{/if}}
    {{else}}
        
            <div
                class="pxp-image"
                src="{{publication.thumbnails.default}}"
            ></div>
        
        <h3
            class="publication-title"
        ></h3>
        <div
            class="publication-description"
        ></div>
        {{#if publication}}
            <div class="publication-properties">
                {{#each publication.properties}}
                    <div class="publication-property {{property.key}}">
                        {{property.value}}
                    </div>
                {{/each}}
            </div>
        {{/if}}
        {{#if contentsPerYear}}
            <div
                class="publication-issues-per-year"
            ></div>
        {{/if}}
    {{/if}}