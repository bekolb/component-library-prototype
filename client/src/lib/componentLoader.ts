import { render } from "lit-html";

const templateModules = import.meta.glob("/components/**/template.js", {
  eager: true,
});
const ghostTemplateModules = import.meta.glob(
  "/components/**/ghost-template.js",
  { eager: true },
);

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
  template: Function;
  templateSource?: string;
  ghostTemplate?: Function;
  ghostTemplateSource?: string;
  scss: string;
  paramSchema: any;
  testData: Record<string, any>;
  onload?: string;
  ondestroy?: string;
  test?: string;
}

export async function loadManifest() {
  const response = await fetch("/manifest.json");
  return response.json();
}

export async function loadComponent(
  componentPath: string,
): Promise<ComponentData> {
  console.log("Loading component: ", componentPath);
  const basePath = `/${componentPath}`;

  const [config, readme, scss, paramSchema, testData] = await Promise.all([
    fetch(`${basePath}/config.json`).then((r) => r.json()),
    fetch(`${basePath}/readme.md`).then((r) => r.text()),
    fetch(`${basePath}/default.scss`).then((r) => r.text()),
    fetch(`${basePath}/param-schema.json`).then((r) => r.json()),
    fetch(`${basePath}/test-data.json`).then((r) => r.json()),
  ]);

  let template, ghostTemplate, templateSource, ghostTemplateSource;

  const templateKey = `/${componentPath}/template.js`;
  console.log("Template for ${templateKey}: ", templateModules);
  const templateModule = templateModules[templateKey] as any;
  if (templateModule) {
    const componentName = componentPath.split("/").pop() || "";
    const camelCaseName = componentName.replace(/-([a-z])/g, (g) =>
      g[1].toUpperCase(),
    );
    const templateFunctionName = `${camelCaseName}Template`;
    template =
      templateModule[templateFunctionName] ||
      templateModule.default ||
      Object.values(templateModule)[0];
  }

  try {
    templateSource = await fetch(`${basePath}/template.js`).then((r) =>
      r.text(),
    );
  } catch (e) {}

  const ghostTemplateKey = `/${componentPath}/ghost-template.js`;
  const ghostTemplateModule = ghostTemplateModules[ghostTemplateKey] as any;
  if (ghostTemplateModule) {
    const componentName = componentPath.split("/").pop() || "";
    const camelCaseName = componentName.replace(/-([a-z])/g, (g) =>
      g[1].toUpperCase(),
    );
    const ghostTemplateFunctionName = `${camelCaseName}GhostTemplate`;
    ghostTemplate =
      ghostTemplateModule[ghostTemplateFunctionName] ||
      ghostTemplateModule.default ||
      Object.values(ghostTemplateModule)[0];
  }

  try {
    ghostTemplateSource = await fetch(`${basePath}/ghost-template.js`).then(
      (r) => r.text(),
    );
  } catch (e) {}

  let onload, ondestroy, test;
  try {
    onload = await fetch(`${basePath}/onload.js`).then((r) => r.text());
  } catch (e) {}

  try {
    ondestroy = await fetch(`${basePath}/ondestroy.js`).then((r) => r.text());
  } catch (e) {}

  try {
    test = await fetch(`${basePath}/test.js`).then((r) => r.text());
  } catch (e) {}

  const result = {
    config,
    readme,
    template,
    templateSource,
    ghostTemplate,
    ghostTemplateSource,
    scss,
    paramSchema,
    testData,
    onload,
    ondestroy,
    test,
  };

  console.log("Loaded component data:", result);
  return result;
}

export function renderComponent(template: Function, data: any): string {
  try {
    console.log("Rendering component with template:", template);
    const result = template(data);
    console.log("Rendered component result:", result);
    const container = document.createElement("div");
    render(result, container);
    console.log("Rendered component into container:", container.innerHTML);
    return container.innerHTML;
  } catch (error) {
    console.error("Error rendering component:", error);
    return `<div class="error">Error rendering component: ${error instanceof Error ? error.message : "Unknown error"}</div>`;
  }
}

export function compileScss(scss: string): string {
  return scss;
}
