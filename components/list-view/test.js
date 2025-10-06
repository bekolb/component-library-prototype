import 'jsdom-global/register';
import { expect } from 'chai';
import { render } from 'lit-html';
import fs from 'fs';
import path from 'path';

describe('ListView Component', () => {
  let template;
  let testData;

  const renderToString = (templateResult) => {
    const container = document.createElement('div');
    render(templateResult, container);
    return container.innerHTML;
  };

  before(async () => {
    const templateModule = await import('./template.js');
    template = templateModule.listViewTemplate;
    
    testData = JSON.parse(
      fs.readFileSync(path.join(__dirname, 'test-data.json'), 'utf-8')
    );
  });

  it('should render vertical list with items', () => {
    const result = renderToString(template(testData.verticalList));
    expect(result).to.include('list-view--vertical');
    expect(result).to.include('First Item');
    expect(result).to.include('Second Item');
    expect(result).to.include('Third Item');
  });

  it('should render grid layout with columns', () => {
    const result = renderToString(template(testData.gridList));
    expect(result).to.include('list-view--grid');
    expect(result).to.include('data-columns="3"');
    expect(result).to.include('Component A');
    expect(result).to.include('Component F');
  });

  it('should render horizontal list', () => {
    const result = renderToString(template(testData.horizontalList));
    expect(result).to.include('list-view--horizontal');
    expect(result).to.include('Laptop');
    expect(result).to.include('$999');
  });

  it('should show empty message when no items', () => {
    const result = renderToString(template(testData.emptyList));
    expect(result).to.include('list-view__empty');
    expect(result).to.include('No components available at this time');
  });

  it('should include gap class', () => {
    const result = renderToString(template(testData.gridList));
    expect(result).to.include('list-view--gap-large');
  });

  it('should include data-index for items', () => {
    const result = renderToString(template(testData.verticalList));
    expect(result).to.include('data-index="0"');
    expect(result).to.include('data-index="1"');
    expect(result).to.include('data-index="2"');
  });
});
