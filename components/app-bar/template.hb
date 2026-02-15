<div class="app-bar{{#if class}} {{class}}{{/if}}"{{#if id}} id="{{id}}"{{/if}}>
  {{#if scrollBehavior}}<div class="app-bar__scrollBehavior">{{scrollBehavior}}</div>{{/if}}
  {{#if logo}}
    <div class="app-bar__logo">logo</div>
  {{/if}}
  {{#if title}}<div class="app-bar__title">{{title}}</div>{{/if}}
  {{#if leftButton}}<div class="app-bar__leftButton">{{leftButton}}</div>{{/if}}
  {{#if rightButton}}<div class="app-bar__rightButton">{{rightButton}}</div>{{/if}}
  {{#if tap}}<div class="app-bar__tap">{{tap}}</div>{{/if}}
  {{#if template}}<div class="app-bar__template" data-template="{{template}}"></div>{{/if}}
</div>