# ActionExecutorComponent Component

## Parameters

- `message` (string): message configuration property
- `variables` (array): variables configuration property
- `mode` (string): mode configuration property
- `action` (string): action configuration property
- `template` (string): Display template variant
- `id` (string): Element ID
- `class` (string): CSS class(es) for the element

## Dependencies

- ..
- spinner

## Usage

Use this component to trigger asynchronous operations while providing visual feedback to the user. It renders a loading spinner during execution and displays a configurable message. Place it wherever you need to run an action (such as a form submission or API call) and want to keep the user informed of the operation's progress.
