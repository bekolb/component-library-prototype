import Handlebars from 'handlebars';

Handlebars.registerHelper('eq', function(a: any, b: any) {
  return a === b;
});

export interface ComponentManifest {
  id: string;
  name: string;
  path: string;
  description: string;
}

export interface ComponentConfig {
  name: string;
  skipSSR: boolean;
  lazyLoad: boolean;
  contextRequirements: string[];
  dependencies: string[];
}

export interface ComponentData {
  config: ComponentConfig;
  readme: string;
  template: string;
  ghostTemplate?: string;
  scss: string;
  paramSchema: any;
  testData: Record<string, any>;
  onload?: string;
  ondestroy?: string;
  test?: string;
}

export async function loadManifest() {
  const response = await fetch('/manifest.json');
  return response.json();
}

export async function loadComponent(componentPath: string): Promise<ComponentData> {
  const basePath = `/${componentPath}`;
  
  const [config, readme, template, scss, paramSchema, testData] = await Promise.all([
    fetch(`${basePath}/config.json`).then(r => r.json()),
    fetch(`${basePath}/readme.md`).then(r => r.text()),
    fetch(`${basePath}/template.hb`).then(r => r.text()),
    fetch(`${basePath}/default.scss`).then(r => r.text()),
    fetch(`${basePath}/param-schema.json`).then(r => r.json()),
    fetch(`${basePath}/test-data.json`).then(r => r.json()),
  ]);

  let ghostTemplate;
  try {
    ghostTemplate = await fetch(`${basePath}/ghost-template.hb`).then(r => r.text());
  } catch (e) {
    // Ghost template is optional
  }

  let onload, ondestroy, test;
  try {
    onload = await fetch(`${basePath}/onload.js`).then(r => r.text());
  } catch (e) {}
  
  try {
    ondestroy = await fetch(`${basePath}/ondestroy.js`).then(r => r.text());
  } catch (e) {}
  
  try {
    test = await fetch(`${basePath}/test.js`).then(r => r.text());
  } catch (e) {}

  return {
    config,
    readme,
    template,
    ghostTemplate,
    scss,
    paramSchema,
    testData,
    onload,
    ondestroy,
    test,
  };
}

export function renderComponent(template: string, data: any): string {
  try {
    const compiled = Handlebars.compile(template);
    return compiled(data);
  } catch (error) {
    console.error('Error rendering component:', error);
    return `<div class="error">Error rendering component: ${error instanceof Error ? error.message : 'Unknown error'}</div>`;
  }
}

export function compileScss(scss: string): string {
  return scss;
}
