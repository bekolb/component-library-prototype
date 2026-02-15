import { expect } from 'chai';
import Handlebars from 'handlebars';
import fs from 'fs';
import path from 'path';

Handlebars.registerHelper('eq', function(a, b) {
  return a === b;
});

describe('PublicationCompletionComponent Component', () => {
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

  it('should render with default test data', () => {
    const result = template(testData.default);
    expect(result).to.be.a('string');
    expect(result.length).to.be.greaterThan(0);
  });

  it('should render with variant test data', () => {
    const result = template(testData.variant);
    expect(result).to.be.a('string');
    expect(result.length).to.be.greaterThan(0);
  });
});
