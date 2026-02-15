# SubscriptionComponent Component

## Parameters

- `fallback` (string): fallback configuration property
- `template` (object): template configuration property
- `maxDisplayIssues` (number): maxDisplayIssues configuration property
- `issueFilter` (string): issueFilter configuration property
- `purchase` (string): purchase configuration property
- `titleMessage` (string): titleMessage configuration property
- `purchaseButtonMessage` (string): purchaseButtonMessage configuration property
- `purchaseUnavailableButtonMessage` (string): purchaseUnavailableButtonMessage configuration property
- `promotionMessage` (string): promotionMessage configuration property
- `promotionAdditionalMessage` (string): promotionAdditionalMessage configuration property
- `priceMessage` (string): priceMessage configuration property
- `finalPriceMessage` (string): finalPriceMessage configuration property
- `introductoryPriceMessage` (string): introductoryPriceMessage configuration property
- `trialPriceMessage` (string): trialPriceMessage configuration property
- `discountPriceMessage` (string): discountPriceMessage configuration property
- `descriptionMessage` (string): descriptionMessage configuration property
- `customMessages` (object): customMessages configuration property
- `id` (string): Element ID
- `class` (string): CSS class(es) for the element

## Dependencies

- ..
- image
- spinner

## Usage

Use this component to display subscription details with a preview of included issues. It renders a stacked layout of issue cover images along with the subscription title, giving users a visual overview of what the subscription includes. Configure `maxDisplayIssues` to control how many issue covers are shown in the preview stack.
