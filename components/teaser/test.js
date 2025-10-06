import 'jsdom-global/register';
import { expect } from 'chai';
import { render } from 'lit-html';
import fs from 'fs';
import path from 'path';

describe('Teaser Component', () => {
  let template;
  let testData;

  const renderToString = (templateResult) => {
    const container = document.createElement('div');
    render(templateResult, container);
    return container.innerHTML;
  };

  before(async () => {
    const templateModule = await import('./template.js');
    template = templateModule.teaserTemplate;
    
    testData = JSON.parse(
      fs.readFileSync(path.join(__dirname, 'test-data.json'), 'utf-8')
    );
  });

  it('should render article teaser with all elements', () => {
    const result = renderToString(template(testData.article));
    expect(result).to.include('Getting Started with Component Libraries');
    expect(result).to.include('teaser__title');
    expect(result).to.include('teaser__description');
    expect(result).to.include('teaser__link');
    expect(result).to.include('Read Article');
  });

  it('should render image with correct src and alt', () => {
    const result = renderToString(template(testData.article));
    expect(result).to.include('src="https://images.unsplash.com');
    expect(result).to.include('alt="Laptop on desk with code"');
    expect(result).to.include('loading="lazy"');
  });

  it('should use default link text when not provided', () => {
    const result = renderToString(template(testData.tutorial));
    expect(result).to.include('Read More');
  });

  it('should include custom className', () => {
    const customData = { ...testData.article, className: 'featured' };
    const result = renderToString(template(customData));
    expect(result).to.include('featured');
  });
});
