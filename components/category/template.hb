{{#if (eq template "latest")}}
    <h3 class="category-title">{{category.name}}</h3>
    <div class="category-issues">
        {{#each issues}}
            <div class="pxp-issue"></div>
        {{/each}}
    </div>
{{else}}
    <div class="pxp-image" data-src="{{category.thumbnails.default}}"></div>
    <h3 class="category-title">{{category.name}}</h3>
    {{#if category.properties}}
        <div class="category-properties">
            {{#each category.properties}}
                <div class="category-property">{{this}}</div>
            {{/each}}
        </div>
    {{/if}}
{{/if}}
