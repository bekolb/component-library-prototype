{{#if sideMenuVisible}}
    <div class="side-menu-backdrop"></div>
    <div class="menu">
        <div class="items">
            {{#if menuActions}}
                <div class="menu-actions">
                    {{#each menuActions}}
                        <div class="pxp-button">{{{this.html}}}</div>
                    {{/each}}
                </div>
            {{/if}}
            {{#each menus}}
                <div
                    class="menu-content"
                    data-pxp-menu-name="{{this.name}}"
                >
                    {{#each (lookup ../menuItems this.name)}}
                        <div
                            class="pxp-button"
                            title="{{this.description}}"
                        >{{{this.html}}}</div>
                    {{/each}}
                </div>
            {{/each}}
        </div>
    </div>
{{/if}}

{{#if inlineMenuVisible}}
    <div class="menu">
        <div class="items">
            {{#if menuActions}}
                <div class="menu-actions">
                    {{#each menuActions}}
                        <div class="pxp-button">{{{this.html}}}</div>
                    {{/each}}
                </div>
            {{/if}}

            {{#each menus}}
                <ul
                    class="menu-content"
                    data-pxp-menu-name="{{this.name}}"
                >
                    {{#each (lookup ../menuItems this.name)}}
                        <li
                            data-depth="{{this.depth}}"
                            data-child-items="{{this.hasChildren}}"
                            data-item-id="{{this.id}}"
                        >
                            <div class="pxp-button" title="{{this.description}}">{{{this.html}}}</div>
                            {{#if this.childItems.length}}
                                <ul class="menu-item-children">
                                    {{#each this.childItems}}
                                        <li
                                            data-depth="{{this.depth}}"
                                            data-item-id="{{this.id}}"
                                        >
                                            <div class="pxp-button" title="{{this.description}}">{{{this.html}}}</div>
                                        </li>
                                    {{/each}}
                                </ul>
                            {{/if}}
                        </li>
                    {{/each}}
                </ul>
            {{/each}}
        </div>
    </div>
{{/if}}