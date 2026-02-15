# PublicationComponent Component

## Parameters

- `template` (object): template configuration property
- `currentContent` (string): currentContent configuration property
- `currentIssue` (string): currentIssue configuration property
- `tapIssue` (string): tapIssue configuration property
- `tapContent` (string): tapContent configuration property
- `titleMessage` (string): titleMessage configuration property
- `descriptionMessage` (string): descriptionMessage configuration property
- `contentsPerYearMessage` (string): contentsPerYearMessage configuration property
- `issuesPerYearMessage` (string): issuesPerYearMessage configuration property
- `id` (string): Element ID
- `class` (string): CSS class(es) for the element

## Dependencies

- ..
- issue
- image
- content

## Usage

Use this component to display a full publication with its title, list of issues, and associated content items. It renders the publication overview page where users can browse and select individual issues or content pieces. Configure `tapIssue` to handle navigation when a user selects an issue from the list.
