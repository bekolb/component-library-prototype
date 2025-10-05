import { expect } from 'chai';
import Handlebars from 'handlebars';
import fs from 'fs';
import path from 'path';

describe('Teaser Component', () => {
  let template;
  let ghostTemplate;
  let testData;

  before(() => {
    const templateSource = fs.readFileSync(
      path.join(__dirname, 'template.hb'),
      'utf-8'
    );
    template = Handlebars.compile(templateSource);
    
    const ghostTemplateSource = fs.readFileSync(
      path.join(__dirname, 'ghost-template.hb'),
      'utf-8'
    );
    ghostTemplate = Handlebars.compile(ghostTemplateSource);
    
    testData = JSON.parse(
      fs.readFileSync(path.join(__dirname, 'test-data.json'), 'utf-8')
    );
  });

  it('should render article teaser with all elements', () => {
    const result = template(testData.article);
    expect(result).to.include('Getting Started with Component Libraries');
    expect(result).to.include('teaser__title');
    expect(result).to.include('teaser__description');
    expect(result).to.include('teaser__link');
    expect(result).to.include('Read Article');
  });

  it('should render image with correct src and alt', () => {
    const result = template(testData.article);
    expect(result).to.include('src="https://images.unsplash.com');
    expect(result).to.include('alt="Laptop on desk with code"');
    expect(result).to.include('loading="lazy"');
  });

  it('should use default link text when not provided', () => {
    const result = template(testData.tutorial);
    expect(result).to.include('Read More');
  });

  it('should render ghost template with loading state', () => {
    const result = ghostTemplate({});
    expect(result).to.include('teaser--loading');
    expect(result).to.include('teaser__image-skeleton');
    expect(result).to.include('teaser__title-skeleton');
    expect(result).to.include('teaser__description-skeleton');
  });

  it('should include custom className', () => {
    const customData = { ...testData.article, className: 'featured' };
    const result = template(customData);
    expect(result).to.include('featured');
  });
});
