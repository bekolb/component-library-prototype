<!-- templates --> {{#if item.type === 'search'}} <!-- as discussed with Rafa, will only be implemented if we find a customer that needs header or footer --> <!-- https://purplepublish.atlassian.net/browse/APPWEB-3374 --> <div class="app-menu-search">TODO SEARCH CONTAINER</div> } {{#if item.type === 'image'}} <!-- as discussed with Rafa, will only be implemented if we find a customer that needs header or footer --> <!-- https://purplepublish.atlassian.net/browse/APPWEB-3375 --> <div class="app-menu-image">TODO IMAGE CONTAINER</div> } <li> <a class="app-menu-entry" [class.app-menu-entry-active]="item.active"> <span class="app-menu-entry-icon"></span> <span class="app-menu-entry-title">{{ item.title }}</span> </a> </li> <!-- layout -->
{{#if header}} <div class="app-menu-xml-header"> {{#each items}} } </div>
}
{{#if dynamicEntries}} <ul class="app-menu-xml-dynamic-entries"> {{#each items}} } </ul>
}
{{#if footer}} <div class="app-menu-xml-footer"> {{#each items}} } </div>
}