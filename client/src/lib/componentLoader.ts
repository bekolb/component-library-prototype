import Handlebars from 'handlebars';

Handlebars.registerHelper('eq', function(a: any, b: any) {
  return a === b;
});

const litComponentModules = import.meta.glob<any>('../../../components/*/component.ts', { eager: false });

const normalizedModules: Record<string, () => Promise<any>> = {};
for (const [path, loader] of Object.entries(litComponentModules)) {
  const match = path.match(/components\/([^\/]+)\/component\.ts$/);
  if (match) {
    const componentId = match[1];
    normalizedModules[`components/${componentId}`] = loader as () => Promise<any>;
  }
}

export interface ComponentManifest {
  id: string;
  name: string;
  path: string;
  description: string;
  useLit?: boolean;
}

export interface ComponentConfig {
  name: string;
  skipSSR: boolean;
  lazyLoad: boolean;
  contextRequirements: string[];
  dependencies: string[];
  useLit?: boolean;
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
  componentModule?: any;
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

  let componentModule;
  if (config.useLit) {
    try {
      const moduleLoader = normalizedModules[componentPath];
      if (moduleLoader) {
        componentModule = await moduleLoader();
        console.log('Successfully loaded Lit component module for', componentPath);
      } else {
        console.error(`No module loader found for ${componentPath}. Available:`, Object.keys(normalizedModules));
      }
    } catch (e) {
      console.error(`Failed to load Lit component module for ${componentPath}:`, e);
    }
  }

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
    componentModule,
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

export function createLitComponent(componentData: ComponentData, params: any): HTMLElement | null {
  if (!componentData.componentModule) {
    console.error('No component module available');
    return null;
  }

  if (typeof componentData.componentModule.createLabelComponent === 'function') {
    return componentData.componentModule.createLabelComponent(params);
  } else if (typeof componentData.componentModule.createTeaserComponent === 'function') {
    return componentData.componentModule.createTeaserComponent(params);
  } else if (typeof componentData.componentModule.createContainerComponent === 'function') {
    return componentData.componentModule.createContainerComponent(params);
  } else if (typeof componentData.componentModule.createListViewComponent === 'function') {
    return componentData.componentModule.createListViewComponent(params);
  }

  console.error('No factory function found in component module');
  return null;
}

export function compileScss(scss: string): string {
  return scss;
}
