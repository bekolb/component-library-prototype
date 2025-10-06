import 'jsdom-global/register';
import { expect } from 'chai';
import { render } from 'lit-html';
import fs from 'fs';
import path from 'path';

describe('Label Component', () => {
  let template;
  let testData;

  const renderToString = (templateResult) => {
    const container = document.createElement('div');
    render(templateResult, container);
    return container.innerHTML;
  };

  before(async () => {
    const templateModule = await import('./template.js');
    template = templateModule.labelTemplate;
    
    testData = JSON.parse(
      fs.readFileSync(path.join(__dirname, 'test-data.json'), 'utf-8')
    );
  });

  it('should render basic label', () => {
    const result = renderToString(template(testData.basic));
    expect(result).to.include('Basic Label');
    expect(result).to.include('<span');
    expect(result).to.include('class="label"');
  });

  it('should render form label with htmlFor attribute', () => {
    const result = renderToString(template(testData.formLabel));
    expect(result).to.include('Username');
    expect(result).to.include('<label');
    expect(result).to.include('for="username-input"');
    expect(result).to.include('required');
  });

  it('should apply custom className', () => {
    const result = renderToString(template(testData.mutedLabel));
    expect(result).to.include('muted');
  });

  it('should render text content correctly', () => {
    const customData = { text: 'Custom Text' };
    const result = renderToString(template(customData));
    expect(result).to.include('Custom Text');
  });
});
