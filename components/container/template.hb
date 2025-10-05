{{#if (eq element "section")}}
<section class="container {{className}}" {{#if id}}id="{{id}}"{{/if}}>
  {{#if children}}
    {{#each children}}
      {{{this}}}
    {{/each}}
  {{/if}}
</section>
{{else if (eq element "article")}}
<article class="container {{className}}" {{#if id}}id="{{id}}"{{/if}}>
  {{#if children}}
    {{#each children}}
      {{{this}}}
    {{/each}}
  {{/if}}
</article>
{{else if (eq element "aside")}}
<aside class="container {{className}}" {{#if id}}id="{{id}}"{{/if}}>
  {{#if children}}
    {{#each children}}
      {{{this}}}
    {{/each}}
  {{/if}}
</aside>
{{else if (eq element "main")}}
<main class="container {{className}}" {{#if id}}id="{{id}}"{{/if}}>
  {{#if children}}
    {{#each children}}
      {{{this}}}
    {{/each}}
  {{/if}}
</main>
{{else if (eq element "header")}}
<header class="container {{className}}" {{#if id}}id="{{id}}"{{/if}}>
  {{#if children}}
    {{#each children}}
      {{{this}}}
    {{/each}}
  {{/if}}
</header>
{{else if (eq element "footer")}}
<footer class="container {{className}}" {{#if id}}id="{{id}}"{{/if}}>
  {{#if children}}
    {{#each children}}
      {{{this}}}
    {{/each}}
  {{/if}}
</footer>
{{else if (eq element "nav")}}
<nav class="container {{className}}" {{#if id}}id="{{id}}"{{/if}}>
  {{#if children}}
    {{#each children}}
      {{{this}}}
    {{/each}}
  {{/if}}
</nav>
{{else}}
<div class="container {{className}}" {{#if id}}id="{{id}}"{{/if}}>
  {{#if children}}
    {{#each children}}
      {{{this}}}
    {{/each}}
  {{/if}}
</div>
{{/if}}
