# PublicationCompletionComponent Component

## Parameters

- `publicationId` (string): publicationId configuration property
- `productFilter` (string): productFilter configuration property
- `maxUnlockableIssues` (number): maxUnlockableIssues configuration property
- `maxUnlockableContents` (number): maxUnlockableContents configuration property
- `unlockableIssuesFilter` (string): unlockableIssuesFilter configuration property
- `unlockableContentsFilter` (string): unlockableContentsFilter configuration property
- `publicationFilter` (string): publicationFilter configuration property
- `titleMessage` (string): titleMessage configuration property
- `promotionTextMessage` (string): promotionTextMessage configuration property
- `purchaseButtonMessage` (string): purchaseButtonMessage configuration property
- `fallback` (string): fallback configuration property
- `maxDisplayIssues` (number): maxDisplayIssues configuration property
- `purchase` (string): purchase configuration property
- `template` (string): Display template variant
- `id` (string): Element ID
- `class` (string): CSS class(es) for the element

## Dependencies

- ..
- issue
- image
- spinner

## Usage

Use this component to prompt users to complete their publication collection by purchasing remaining issues. It renders a visual stack of issue thumbnails alongside a purchase button, highlighting the issues the user has not yet acquired. Configure `maxUnlockableIssues` to limit how many issues are shown in the completion prompt.
