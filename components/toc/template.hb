<div
    class="toc-container"
>
    <!-- Backdrop is intentionally mouse-only; keyboard users use Escape key or close button -->
    <!-- eslint-disable-next-line @angular-eslint/template/click-events-have-key-events, @angular-eslint/template/interactive-supports-focus -->
    <div
        class="toc-backface"
    ></div>
    <div class="toc collapsible">
        <div class="toc-header">
            <div class="toc-title">
                <h2 storefrontTranslate="TOC_TITLE"></h2>
            </div>
            <div class="toc-actions">
                <button
                    class="icon icon-close"
                    aria-label="close"
                ></button>
            </div>
        </div>
        <div
            class="toc-content"
        >
            {{#each dataList}}
                <div
                    class="toc-issue"
                >
                    <div>{{item.name}}</div>
                </div>
            {{/each}}
        </div>
    </div>
</div>