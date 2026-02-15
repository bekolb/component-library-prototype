<div class="publication{{#if class}} {{class}}{{/if}}"{{#if id}} id="{{id}}"{{/if}}>
  {{#if currentContent}}<div class="publication__currentContent">{{currentContent}}</div>{{/if}}
  {{#if currentIssue}}<div class="publication__currentIssue">{{currentIssue}}</div>{{/if}}
  {{#if tapIssue}}<div class="publication__tapIssue">{{tapIssue}}</div>{{/if}}
  {{#if tapContent}}<div class="publication__tapContent">{{tapContent}}</div>{{/if}}
  {{#if titleMessage}}<div class="publication__titleMessage">{{titleMessage}}</div>{{/if}}
  {{#if descriptionMessage}}<div class="publication__descriptionMessage">{{descriptionMessage}}</div>{{/if}}
  {{#if contentsPerYearMessage}}<div class="publication__contentsPerYearMessage">{{contentsPerYearMessage}}</div>{{/if}}
  {{#if issuesPerYearMessage}}<div class="publication__issuesPerYearMessage">{{issuesPerYearMessage}}</div>{{/if}}
</div>