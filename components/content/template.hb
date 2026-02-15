<div class="content{{#if class}} {{class}}{{/if}}"{{#if id}} id="{{id}}"{{/if}}>
  {{#if template}}
    {{#each template}}
      <div class="content__item">{{{this}}}</div>
    {{/each}}
  {{/if}}
  {{#if purchaseOptions}}<div class="content__purchaseOptions">{{purchaseOptions}}</div>{{/if}}
  {{#if downloadOptions}}<div class="content__downloadOptions">{{downloadOptions}}</div>{{/if}}
  {{#if bookmark}}
    <div class="content__bookmark">bookmark</div>
  {{/if}}
  {{#if deleteConfirm}}
    <div class="content__deleteConfirm">deleteConfirm</div>
  {{/if}}
  {{#if lcpPrioritized}}
    <div class="content__lcpPrioritized">lcpPrioritized</div>
  {{/if}}
  {{#if hideComponents}}
    <div class="content__hideComponents">hideComponents</div>
  {{/if}}
  {{#if allData}}
    <div class="content__allData">allData</div>
  {{/if}}
  {{#if publication}}
    <div class="content__publication">publication</div>
  {{/if}}
  {{#if title}}
    <div class="content__title">title</div>
  {{/if}}
  {{#if publicationDate}}
    <div class="content__publicationDate">publicationDate</div>
  {{/if}}
  {{#if description}}
    <div class="content__description">description</div>
  {{/if}}
  {{#if categories}}
    <div class="content__categories">categories</div>
  {{/if}}
  {{#if tags}}
    <div class="content__tags">tags</div>
  {{/if}}
  {{#if properties}}
    <div class="content__properties">properties</div>
  {{/if}}
  {{#if sharing}}
    <div class="content__sharing">sharing</div>
  {{/if}}
  {{#if contentContextKey}}<div class="content__contentContextKey">{{contentContextKey}}</div>{{/if}}
  {{#if tapCover}}<div class="content__tapCover">{{tapCover}}</div>{{/if}}
  {{#if tapContent}}<div class="content__tapContent">{{tapContent}}</div>{{/if}}
  {{#if coverHeight}}<div class="content__coverHeight">{{coverHeight}}</div>{{/if}}
  {{#if titleMessage}}<div class="content__titleMessage">{{titleMessage}}</div>{{/if}}
  {{#if descriptionMessage}}<div class="content__descriptionMessage">{{descriptionMessage}}</div>{{/if}}
  {{#if publicationTitleMessage}}<div class="content__publicationTitleMessage">{{publicationTitleMessage}}</div>{{/if}}
  {{#if customButtons}}
    {{#each customButtons}}
      <div class="content__item">{{{this}}}</div>
    {{/each}}
  {{/if}}
  {{#if renderProperties}}
    {{#each renderProperties}}
      <div class="content__item">{{{this}}}</div>
    {{/each}}
  {{/if}}
  {{#if trackVisible}}
    <div class="content__trackVisible">trackVisible</div>
  {{/if}}
  {{#if trackDelay}}<div class="content__trackDelay">{{trackDelay}}</div>{{/if}}
  {{#if purchase}}
    <div class="content__purchase">purchase</div>
  {{/if}}
  {{#if login}}
    <div class="content__login">login</div>
  {{/if}}
  {{#if coupon}}
    <div class="content__coupon">coupon</div>
  {{/if}}
  {{#if subscribe}}
    <div class="content__subscribe">subscribe</div>
  {{/if}}
</div>