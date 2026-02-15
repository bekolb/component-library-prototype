<div class="issue{{#if class}} {{class}}{{/if}}"{{#if id}} id="{{id}}"{{/if}}>
  {{#if template}}
    {{#each template}}
      <div class="issue__item">{{{this}}}</div>
    {{/each}}
  {{/if}}
  {{#if purchaseOptions}}<div class="issue__purchaseOptions">{{purchaseOptions}}</div>{{/if}}
  {{#if downloadOptions}}<div class="issue__downloadOptions">{{downloadOptions}}</div>{{/if}}
  {{#if bookmark}}
    <div class="issue__bookmark">bookmark</div>
  {{/if}}
  {{#if deleteConfirm}}
    <div class="issue__deleteConfirm">deleteConfirm</div>
  {{/if}}
  {{#if lcpPrioritized}}
    <div class="issue__lcpPrioritized">lcpPrioritized</div>
  {{/if}}
  {{#if hideComponents}}
    <div class="issue__hideComponents">hideComponents</div>
  {{/if}}
  {{#if allData}}
    <div class="issue__allData">allData</div>
  {{/if}}
  {{#if publication}}
    <div class="issue__publication">publication</div>
  {{/if}}
  {{#if title}}
    <div class="issue__title">title</div>
  {{/if}}
  {{#if publicationDate}}
    <div class="issue__publicationDate">publicationDate</div>
  {{/if}}
  {{#if description}}
    <div class="issue__description">description</div>
  {{/if}}
  {{#if categories}}
    <div class="issue__categories">categories</div>
  {{/if}}
  {{#if tags}}
    <div class="issue__tags">tags</div>
  {{/if}}
  {{#if properties}}
    <div class="issue__properties">properties</div>
  {{/if}}
  {{#if sharing}}
    <div class="issue__sharing">sharing</div>
  {{/if}}
  {{#if issueContextKey}}<div class="issue__issueContextKey">{{issueContextKey}}</div>{{/if}}
  {{#if tapCover}}<div class="issue__tapCover">{{tapCover}}</div>{{/if}}
  {{#if tapIssue}}<div class="issue__tapIssue">{{tapIssue}}</div>{{/if}}
  {{#if coverHeight}}<div class="issue__coverHeight">{{coverHeight}}</div>{{/if}}
  {{#if titleMessage}}<div class="issue__titleMessage">{{titleMessage}}</div>{{/if}}
  {{#if descriptionMessage}}<div class="issue__descriptionMessage">{{descriptionMessage}}</div>{{/if}}
  {{#if publicationTitleMessage}}<div class="issue__publicationTitleMessage">{{publicationTitleMessage}}</div>{{/if}}
  {{#if customButtons}}
    {{#each customButtons}}
      <div class="issue__item">{{{this}}}</div>
    {{/each}}
  {{/if}}
  {{#if renderProperties}}
    {{#each renderProperties}}
      <div class="issue__item">{{{this}}}</div>
    {{/each}}
  {{/if}}
  {{#if trackVisible}}
    <div class="issue__trackVisible">trackVisible</div>
  {{/if}}
  {{#if trackDelay}}<div class="issue__trackDelay">{{trackDelay}}</div>{{/if}}
  {{#if showErrorDialog}}<div class="issue__showErrorDialog">{{showErrorDialog}}</div>{{/if}}
  {{#if buttonType}}<div class="issue__buttonType">{{buttonType}}</div>{{/if}}
  {{#if progressType}}<div class="issue__progressType">{{progressType}}</div>{{/if}}
  {{#if statusIndicator}}
    <div class="issue__statusIndicator">statusIndicator</div>
  {{/if}}
</div>