import { expect } from 'chai';
import Handlebars from 'handlebars';
import fs from 'fs';
import path from 'path';

Handlebars.registerHelper('eq', function(a, b) {
  return a === b;
});

describe('Container Component', () => {
  let template;
  let testData;

  before(() => {
    const templateSource = fs.readFileSync(
      path.join(__dirname, 'template.hb'),
      'utf-8'
    );
    template = Handlebars.compile(templateSource);
    
    testData = JSON.parse(
      fs.readFileSync(path.join(__dirname, 'test-data.json'), 'utf-8')
    );
  });

  it('should render as div by default', () => {
    const result = template(testData.basicDiv);
    expect(result).to.include('<div');
    expect(result).to.include('class="container');
    expect(result).to.include('id="main-content"');
  });

  it('should render as section element', () => {
    const result = template(testData.section);
    expect(result).to.include('<section');
    expect(result).to.include('id="features"');
    expect(result).to.include('max-width-lg');
  });

  it('should render as article element', () => {
    const result = template(testData.article);
    expect(result).to.include('<article');
    expect(result).to.include('bg-card');
    expect(result).to.include('id="blog-post"');
  });

  it('should render as nav element', () => {
    const result = template(testData.navigation);
    expect(result).to.include('<nav');
    expect(result).to.include('id="main-nav"');
    expect(result).to.include('bg-muted');
  });

  it('should render as aside element', () => {
    const result = template(testData.aside);
    expect(result).to.include('<aside');
    expect(result).to.include('id="sidebar"');
  });

  it('should apply custom className', () => {
    const result = template(testData.flexContainer);
    expect(result).to.include('flex');
    expect(result).to.include('space-between');
  });

  it('should support grid layout', () => {
    const result = template(testData.gridContainer);
    expect(result).to.include('grid');
    expect(result).to.include('cols-3');
  });
});
