# ListView Component

A flexible list view component for rendering collections of items. Supports various layout modes and customizable item rendering.

## Parameters

- `items` (array, required): Array of items to render
- `layout` (string, optional): Layout mode - "vertical" (default), "horizontal", or "grid"
- `columns` (number, optional): Number of columns for grid layout (default: 3)
- `gap` (string, optional): Gap between items - "small", "medium" (default), "large"
- `className` (string, optional): Additional CSS classes
- `emptyMessage` (string, optional): Message to display when items array is empty

## Usage

```handlebars
{{> list-view 
  items=articleList
  layout="grid"
  columns=3
  gap="medium"
}}
```

## Item Structure

Each item in the array should be an object. The component will render all properties of each item.

Example:
```json
{
  "items": [
    { "id": 1, "title": "Item 1", "description": "..." },
    { "id": 2, "title": "Item 2", "description": "..." }
  ]
}
```

## Features

- Multiple layout modes (vertical, horizontal, grid)
- Responsive grid layout
- Customizable spacing
- Empty state handling
- Automatic list indexing
