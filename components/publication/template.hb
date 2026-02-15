{{#if (eq template "latest")}}
    <h3 class="publication-title">{{publication.name}}</h3>
    <div class="publication-issues">
        {{#if config}}
            {{#each contents}}
                {{#if this.isIssue}}
                    <div class="pxp-content">{{{this.html}}}</div>
                {{else}}
                    <div class="pxp-issue">{{{this.html}}}</div>
                {{/if}}
            {{/each}}
        {{/if}}
    </div>
{{else if (eq template "meta")}}
    <h3 class="publication-title">{{publication.name}}</h3>
    <div class="publication-description">{{{publication.description}}}</div>
    {{#if publication}}
        <div class="publication-properties">
            {{#each publication.properties}}
                <div class="publication-property {{this.key}}">
                    {{this.value}}
                </div>
            {{/each}}
        </div>
    {{/if}}
    {{#if contentsPerYear}}
        <div class="publication-issues-per-year">{{{contentsPerYear}}}</div>
    {{/if}}
{{else}}
    <div class="publication-image">
        <div
            class="pxp-image"
            data-src="{{publication.thumbnails.default}}"
        ></div>
    </div>
    <h3 class="publication-title">{{publication.name}}</h3>
    <div class="publication-description">{{{publication.description}}}</div>
    {{#if publication}}
        <div class="publication-properties">
            {{#each publication.properties}}
                <div class="publication-property {{this.key}}">
                    {{this.value}}
                </div>
            {{/each}}
        </div>
    {{/if}}
    {{#if contentsPerYear}}
        <div class="publication-issues-per-year">{{{contentsPerYear}}}</div>
    {{/if}}
{{/if}}