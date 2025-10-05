# Teaser Component

A teaser card component that displays an image, title, description, and link. Perfect for article previews, product cards, or content highlights.

## Parameters

- `image` (string, required): URL or path to the image
- `imageAlt` (string, required): Alt text for the image
- `title` (string, required): The teaser title
- `description` (string, required): A brief description
- `link` (string, required): URL for the call-to-action
- `linkText` (string, optional): Text for the link button (default: "Read More")
- `className` (string, optional): Additional CSS classes

## Usage

```handlebars
{{> teaser 
  image="/images/article.jpg" 
  imageAlt="Article preview"
  title="Getting Started" 
  description="Learn the basics in this comprehensive guide"
  link="/articles/getting-started"
  linkText="Learn More"
}}
```

## Features

- Responsive image loading
- Accessible markup with proper ARIA labels
- Hover interactions
- Ghost template support for loading states
- Lazy loading support

## Ghost Template

The component includes a ghost template that displays skeleton placeholders while content is loading, improving perceived performance.
