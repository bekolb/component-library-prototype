import 'jsdom-global/register';
import { expect } from 'chai';
import { render } from 'lit-html';
import fs from 'fs';
import path from 'path';

describe('Container Component', () => {
  let template;
  let testData;

  const renderToString = (templateResult) => {
    const container = document.createElement('div');
    render(templateResult, container);
    return container.innerHTML;
  };

  before(async () => {
    const templateModule = await import('./template.js');
    template = templateModule.containerTemplate;
    
    testData = JSON.parse(
      fs.readFileSync(path.join(__dirname, 'test-data.json'), 'utf-8')
    );
  });

  it('should render as div by default', () => {
    const result = renderToString(template(testData.basicDiv));
    expect(result).to.include('<div');
    expect(result).to.include('class="container');
    expect(result).to.include('id="main-content"');
  });

  it('should render as section element', () => {
    const result = renderToString(template(testData.section));
    expect(result).to.include('<section');
    expect(result).to.include('id="features"');
    expect(result).to.include('max-width-lg');
  });

  it('should render as article element', () => {
    const result = renderToString(template(testData.article));
    expect(result).to.include('<article');
    expect(result).to.include('bg-card');
    expect(result).to.include('id="blog-post"');
  });

  it('should render as nav element', () => {
    const result = renderToString(template(testData.navigation));
    expect(result).to.include('<nav');
    expect(result).to.include('id="main-nav"');
    expect(result).to.include('bg-muted');
  });

  it('should render as aside element', () => {
    const result = renderToString(template(testData.aside));
    expect(result).to.include('<aside');
    expect(result).to.include('id="sidebar"');
  });

  it('should apply custom className', () => {
    const result = renderToString(template(testData.flexContainer));
    expect(result).to.include('flex');
    expect(result).to.include('space-between');
  });

  it('should support grid layout', () => {
    const result = renderToString(template(testData.gridContainer));
    expect(result).to.include('grid');
    expect(result).to.include('cols-3');
  });
});
