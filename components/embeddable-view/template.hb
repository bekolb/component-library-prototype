<div class="sticky-elements">
    {{#each visibleStickyChildren}}
        <div class="sticky-child">{{{this.html}}}</div>
    {{/each}}
</div>
<div class="content">
    {{#each enabledChildIndices}}
        <div class="child">{{{this.html}}}</div>
    {{/each}}
</div>