<div class="login{{#if class}} {{class}}{{/if}}"{{#if id}} id="{{id}}"{{/if}}>
  {{#if registerButton}}
    <div class="login__registerButton">registerButton</div>
  {{/if}}
  {{#if logoutButton}}<div class="login__logoutButton">{{logoutButton}}</div>{{/if}}
  {{#if onSuccess}}<div class="login__onSuccess">{{onSuccess}}</div>{{/if}}
  {{#if onLogout}}<div class="login__onLogout">{{onLogout}}</div>{{/if}}
  {{#if password}}
    <div class="login__password">password</div>
  {{/if}}
  {{#if userInputType}}<div class="login__userInputType">{{userInputType}}</div>{{/if}}
  {{#if template}}<div class="login__template" data-template="{{template}}"></div>{{/if}}
</div>