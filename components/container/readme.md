# Container Component

A flexible container component that can render as various HTML container elements (div, section, article, aside, main, header, footer, nav).

## Parameters

- `element` (string, optional): The HTML element to render as (default: "div")
  - Options: "div", "section", "article", "aside", "main", "header", "footer", "nav"
- `className` (string, optional): Additional CSS classes
- `id` (string, optional): ID attribute for the element
- `children` (array, optional): Child components to render within the container

## Usage

```handlebars
{{> container 
  element="section"
  className="hero-section"
  id="hero"
}}
```

## Features

- Semantic HTML elements
- Flexible content wrapping
- Supports nested components
- Customizable styling
- Accessible markup

## Examples

### Section Container
```handlebars
{{> container element="section" className="features"}}
```

### Article Container
```handlebars
{{> container element="article" className="blog-post" id="post-123"}}
```

### Navigation Container
```handlebars
{{> container element="nav" className="main-navigation"}}
```

## Use Cases

- Page sections and layouts
- Semantic content grouping
- Component composition
- Accessibility improvements
