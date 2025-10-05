# Label Component

A simple, flexible label component for displaying text content.

## Parameters

- `text` (string, required): The text content to display
- `htmlFor` (string, optional): The ID of the form element this label is associated with
- `className` (string, optional): Additional CSS classes to apply

## Usage

```handlebars
{{> label text="Username" htmlFor="username-input"}}
```

## Features

- Semantic HTML with proper accessibility
- Optional form element association
- Customizable styling through CSS classes
- Server-side and client-side rendering support

## Examples

### Basic Label
```handlebars
{{> label text="Email Address"}}
```

### Form Label
```handlebars
{{> label text="Password" htmlFor="password-field" className="required"}}
```
