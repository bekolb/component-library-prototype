@switch (template) {
    @case ('latest') {
        <h3 class="category-title">{{category.name}}</h3>
        <div class="category-issues">
            {{#if config}}
                <!-- for loop --> (issue of getIssues(); track trackByElement($index, issue)) {
                    <div class="storefront-issue"
                    >
                    </div>
            {{/if}}
        </div>

    @default {
        <div class="storefront-image"
            src="{{category.thumbnails.default}}"
        >
        </div>
        <h3 class="category-title">{{category.name}}</h3>
        {{#if category}}
            <div class="category-properties">
                <!-- for loop --> (property of category.properties | keyvalue; track trackByProperty($index, property)) {
                    <div class="category-property {{property.key}}">
                        {{property.value}}
                    </div>
            </div>
        {{/if}}