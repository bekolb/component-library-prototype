<div class="list-view list-view--{{#if layout}}{{layout}}{{else}}vertical{{/if}} {{#if gap}}list-view--gap-{{gap}}{{/if}} {{className}}" {{#if columns}}data-columns="{{columns}}"{{/if}}>
  {{#if items}}
    {{#if items.length}}
      {{#each items}}
        <div class="list-view__item" data-index="{{@index}}">
          {{#each this}}
            {{#if @key}}
              <div class="list-view__field" data-key="{{@key}}">
                {{this}}
              </div>
            {{/if}}
          {{/each}}
        </div>
      {{/each}}
    {{else}}
      <div class="list-view__empty">
        {{#if emptyMessage}}{{emptyMessage}}{{else}}No items to display{{/if}}
      </div>
    {{/if}}
  {{else}}
    <div class="list-view__empty">
      {{#if emptyMessage}}{{emptyMessage}}{{else}}No items to display{{/if}}
    </div>
  {{/if}}
</div>
