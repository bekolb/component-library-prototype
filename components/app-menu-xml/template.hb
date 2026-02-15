<!-- templates -->


    {{#if true}}
        <!-- as discussed with Rafa, will only be implemented if we find a customer that needs header or footer -->
        <!-- https://purplepublish.atlassian.net/browse/APPWEB-3374 -->
        <div class="app-menu-search">TODO SEARCH CONTAINER</div>
    {{/if}}
    {{#if true}}
        <!-- as discussed with Rafa, will only be implemented if we find a customer that needs header or footer -->
        <!-- https://purplepublish.atlassian.net/browse/APPWEB-3375 -->
        <div class="app-menu-image">TODO IMAGE CONTAINER</div>
    {{/if}}



    <li>
        <a
            class="app-menu-entry"
            href="{{item.targetUrl}}"
            target="{{item.target}}"
        >
            <span
                class="app-menu-entry-icon"
            ></span>
            <span class="app-menu-entry-title">{{item.title}}</span>
        </a>
    </li>


<!-- layout -->
{{#if header}}
    <div class="app-menu-xml-header">
        {{#each header}}
            
            
        {{/each}}
    </div>
{{/if}}
{{#if dynamicEntries}}
    <ul class="app-menu-xml-dynamic-entries">
        {{#each dynamicEntries}}
            
            
        {{/each}}
    </ul>
{{/if}}
{{#if footer}}
    <div class="app-menu-xml-footer">
        {{#each footer}}
            
            
        {{/each}}
    </div>
{{/if}}