{{#if true}}
    <!-- Backdrop is intentionally mouse-only; keyboard users use Escape key -->
    <!-- eslint-disable-next-line @angular-eslint/template/click-events-have-key-events, @angular-eslint/template/interactive-supports-focus -->
    <div
        class="side-menu-backdrop"
    ></div>
    <!-- eslint-disable-next-line @angular-eslint/template/click-events-have-key-events, @angular-eslint/template/interactive-supports-focus -->
    <div
        class="menu"
    >
        <div class="items">
            {{#if menuActions}}
                <div class="menu-actions">
                    
                    
                        <!-- for --> (action of menuActions; track trackByMenuAction($index, action)) {
                            <div
                                class="pxp-button"
                            ></div>
                    
                </div>
            {{/if}}
            <!-- for --> (menu of menus; track trackByMenu($index, menu)) {
                <div
                    class="menu-content"
                    [attr.menu-name]="domHelper.leanDom ? null : menu.name"
                    [attr.data-pxp-menu-name]="domHelper.leanDom ? menu.name : null"
                >
                    
                    
                        <!-- for --> (item of getCurrentItems(menu); let i = $index; track trackByMenu($index, item)) {
                            <div
                                class="pxp-button"
                                title="{{item.description}}"
                            ></div>
                    
                </div>
        </div>
    </div>
{{/if}}

{{#if true}}
    <!-- eslint-disable-next-line @angular-eslint/template/click-events-have-key-events, @angular-eslint/template/interactive-supports-focus -->
    <div
        class="menu"
    >
        <div class="items">
            {{#if menuActions}}
                <div class="menu-actions">
                    
                    
                        <!-- for --> (action of menuActions; track trackByMenuAction($index, action)) {
                            <div
                                class="pxp-button"
                            ></div>
                    
                </div>
            {{/if}}

            <!-- Recursive Menu template -->

            
                <!-- mouseenter, mouseleave, touchstart events are handled in setupEventListeners func -->
                {{#each items}}
                    <li
                        depth="{{depth}}"
                        [attr.child-items]="!!item?.childItems?.length"
                        [attr.item-id]="item?.id"
                    >
                        {{#if leanDom}}
                            <div class="pxp-button"
                                title="{{item.description}}"
                            ></div>
                        {{/if}}
                        {{#if leanDom}}
                            <div
                                class="pxp-button"
                                title="{{item.description}}"
                            ></div>
                        {{/if}}
                        {{#if item.childItems.length}}
                            <ul
                                class="menu-item-children"
                            >
                                
                                
                            </ul>
                        {{/if}}
                    </li>
                {{/each}}
            

            <!-- Recursive Menu template END -->

            <!-- for --> (menu of menus; track trackByMenu($index, menu)) {
                <ul
                    class="menu-content"
                    [attr.menu-name]="domHelper.leanDom ? null : menu.name"
                    [attr.data-pxp-menu-name]="domHelper.leanDom ? menu.name : null"
                >
                    
                    
                </ul>
        </div>
    </div>
{{/if}}