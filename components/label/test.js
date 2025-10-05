import { expect } from 'chai';
import Handlebars from 'handlebars';
import fs from 'fs';
import path from 'path';

describe('Label Component', () => {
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

  it('should render basic label', () => {
    const result = template(testData.basic);
    expect(result).to.include('Basic Label');
    expect(result).to.include('<span');
    expect(result).to.include('class="label"');
  });

  it('should render form label with htmlFor attribute', () => {
    const result = template(testData.formLabel);
    expect(result).to.include('Username');
    expect(result).to.include('<label');
    expect(result).to.include('for="username-input"');
    expect(result).to.include('required');
  });

  it('should apply custom className', () => {
    const result = template(testData.mutedLabel);
    expect(result).to.include('muted');
  });

  it('should render text content correctly', () => {
    const customData = { text: 'Custom Text' };
    const result = template(customData);
    expect(result).to.include('Custom Text');
  });
});
