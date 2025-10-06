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
  
  const fetchJson = async (url: string) => {
    const response = await fetch(url);
    if (!response.ok) {
      throw new Error(`Failed to fetch ${url}: ${response.status}`);
    }
    return response.json();
  };

  const fetchText = async (url: string) => {
    const response = await fetch(url);
    if (!response.ok) {
      throw new Error(`Failed to fetch ${url}: ${response.status}`);
    }
    const contentType = response.headers.get('content-type');
    if (contentType?.includes('text/html')) {
      throw new Error(`Failed to fetch ${url}: received HTML instead of expected content`);
    }
    return response.text();
  };

  const [config, readme, template, scss, paramSchema, testData] = await Promise.all([
    fetchJson(`${basePath}/config.json`),
    fetchText(`${basePath}/readme.md`),
    fetchText(`${basePath}/template.hb`),
    fetchText(`${basePath}/default.scss`),
    fetchJson(`${basePath}/param-schema.json`),
    fetchJson(`${basePath}/test-data.json`),
  ]);

  let ghostTemplate;
  try {
    ghostTemplate = await fetchText(`${basePath}/ghost-template.hb`);
  } catch (e) {
    // Ghost template is optional - file doesn't exist or is invalid
  }

  let onload, ondestroy, test;
  try {
    onload = await fetchText(`${basePath}/onload.js`);
  } catch (e) {}
  
  try {
    ondestroy = await fetchText(`${basePath}/ondestroy.js`);
  } catch (e) {}
  
  try {
    test = await fetchText(`${basePath}/test.js`);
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
