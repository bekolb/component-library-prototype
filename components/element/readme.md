# ElementComponent Component

## Parameters

- `selector` (object): selector configuration property
- `viewTemplate` (string): viewTemplate configuration property
- `component` (string): component configuration property
- `rootMargin` (string): rootMargin configuration property
- `options` (object): options configuration property
- `width` (string): width configuration property
- `template` (string): Display template variant
- `id` (string): Element ID
- `class` (string): CSS class(es) for the element

## Dependencies

- ..
- component-loader.service
- spinner

## Usage

Use this component to dynamically load and render child components with a loading state fallback. It renders a spinner while the target component is being loaded, then displays the resolved component once ready. This is useful for lazy-loading components or rendering components determined at runtime via the `selector` parameter.
