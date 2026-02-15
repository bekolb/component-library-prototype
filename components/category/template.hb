{{#if (eq template "latest")}}
        <h3 class="category-title">{{category.name}}</h3>
        <div class="category-issues">
            {{#if config}}
                <!-- for --> (issue of getIssues(); track trackByElement($index, issue)) {
                    <div class="pxp-issue"
                    >
                    </div>
            {{/if}}
        </div>
    {{else}}
        <div class="pxp-image"
            src="{{category.thumbnails.default}}"
        >
        </div>
        <h3 class="category-title">{{category.name}}</h3>
        {{#if category}}
            <div class="category-properties">
                <!-- for --> (property of category.properties | keyvalue; track trackByProperty($index, property)) {
                    <div class="category-property {{property.key}}">
                        {{property.value}}
                    </div>
            </div>
        {{/if}}
    {{/if}}