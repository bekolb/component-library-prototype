# Component Library Repository Design Guidelines

## Design Approach: Developer-Focused Design System

**Selected Approach**: Design System (Developer Productivity Focus)  
**References**: VS Code, Storybook, Linear, GitHub UI  
**Core Principle**: Clean, functional interface that prioritizes code readability, documentation clarity, and efficient workflow for developers.

---

## Color Palette

### Dark Mode (Primary Theme)
**Background Hierarchy**:
- Base: 220 13% 9% (deepest background)
- Surface: 220 13% 13% (elevated panels)
- Elevated: 220 13% 18% (cards, modals)

**Text Colors**:
- Primary: 220 9% 85%
- Secondary: 220 9% 60%
- Tertiary: 220 9% 45%

**Brand Colors**:
- Primary Accent: 210 100% 60% (interactive elements, links)
- Success: 142 76% 45% (test pass, valid states)
- Error: 0 72% 55% (test fail, errors)
- Warning: 38 92% 55% (warnings, pending)

**Code Syntax Highlighting**:
- Keywords: 207 82% 66%
- Strings: 95 38% 62%
- Functions: 221 87% 60%
- Comments: 220 9% 45%

### Light Mode (Optional Alternative)
- Base: 0 0% 98%
- Surface: 0 0% 100%
- Text Primary: 220 9% 15%
- Accent: 210 100% 50%

---

## Typography

**Font Stack**:
- **Code/Monospace**: 'JetBrains Mono', 'Fira Code', 'Consolas', monospace
- **UI Text**: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif

**Text Scales**:
- Page Title: 24px, semibold (component library header)
- Section Heading: 18px, semibold (documentation sections)
- Component Title: 16px, medium (component names)
- Body Text: 14px, regular (documentation)
- Code Text: 13px, regular (all code displays)
- Small Labels: 12px, medium (metadata, tags)

**Line Heights**: 1.5 for documentation, 1.4 for code blocks

---

## Layout System

**Spacing Units**: Use Tailwind spacing primitives: 2, 3, 4, 6, 8, 12, 16 (e.g., p-4, gap-6, mt-8)

**Grid Structure**:
- **Three-Column Layout** for index.html:
  - Left Sidebar (280px fixed): Component/library navigation tree
  - Main Panel (flexible, min 600px): Component preview and documentation
  - Right Sidebar (320px collapsible): File explorer and test controls

**Responsive Breakpoints**:
- < 1280px: Collapse right sidebar, add toggle
- < 768px: Stack single column, drawer navigation

**Container Constraints**:
- Max content width: none (full viewport utilization)
- Documentation prose: max-w-3xl for readability
- Code blocks: full width with horizontal scroll

---

## Component Library

### Navigation Sidebar
- Tree structure with expand/collapse
- Search input at top (with keyboard shortcut indicator)
- Category grouping: Components / Libraries
- Icons: folder (collapsed), folder-open (expanded), file
- Hover state: subtle background (220 13% 20%)
- Active state: accent background (210 100% 60% at 15% opacity)

### Component Detail View
**Tab Navigation** (horizontal tabs):
- Preview | Documentation | Source Files | Tests
- Active tab: border-bottom accent color (2px)
- Tab hover: slight background lift

**Preview Panel**:
- Test data selector: dropdown in top-right
- Component display area: centered card with light border
- Viewport size controls: Desktop/Tablet/Mobile toggles
- Background color toggle for contrast testing

**Documentation Section**:
- Rendered markdown from readme.md
- Clean typography hierarchy
- Code snippets with syntax highlighting
- Copy button on all code blocks

**File Explorer**:
- Tree view of component files
- File type icons (json, js, scss, hb, md)
- Click to view file contents in modal or inline
- Syntax highlighting for all file types

**Test Panel**:
- Test suite list with pass/fail indicators
- Run All / Run Selected buttons
- Real-time test output console
- Success/failure summary badges

### Code Display
- Dark theme consistent with VS Code
- Line numbers in gutter (muted color)
- Syntax highlighting as specified in color palette
- Copy button (top-right, appears on hover)
- File path breadcrumb above code block

### Manifest Dashboard
- Grid of component cards (2-3 columns)
- Each card: component name, description snippet, tag count
- Search and filter controls above grid
- Sort options: alphabetical, recently updated, most tested

---

## Interactive States

**Buttons**:
- Primary: accent background, white text, rounded corners (4px)
- Secondary: transparent background, accent border, accent text
- Hover: 10% brightness increase
- Active: slight scale (0.98)

**Form Inputs**:
- Background: surface color
- Border: 1px subtle (220 13% 25%)
- Focus: accent border, no shadow
- Height: 36px (comfortable click target)

**Dropdowns**:
- Menu background: elevated surface
- Border: 1px subtle
- Item hover: surface + 5% brightness
- Selected item: accent background at 15% opacity

---

## Visual Enhancements

**Depth & Elevation**:
- Use subtle borders instead of shadows
- Panels: 1px border (220 13% 25%)
- Cards: 1px border with slight background lift
- Modals: 2px border, darker backdrop (220 13% 5% at 60% opacity)

**Transitions**:
- Sidebar collapse: 200ms ease
- Tab switches: 150ms ease
- Hover states: 100ms ease
- Test execution: progress indicator (indeterminate)

**Icons**:
- Use Heroicons (outline style)
- Size: 20px for navigation, 16px for inline
- Color: inherit text color
- Consistent stroke width

**Status Indicators**:
- Test Pass: green checkmark circle
- Test Fail: red X circle
- Loading: animated spinner (accent color)
- Warning: yellow triangle with exclamation

---

## Special Considerations

**Code Readability Priority**:
- High contrast for syntax elements
- Generous padding in code blocks (p-4)
- Clear distinction between inline code and blocks

**Documentation Clarity**:
- Clear visual separation between sections
- Consistent heading hierarchy
- Adequate whitespace for scanning

**Testing Interface**:
- Clear visual feedback for test states
- Accessible color combinations (not just color-dependent)
- Console output formatted with monospace font

**Performance Indicators**:
- Loading states for component preview rendering
- Skeleton screens for file tree population
- Progress indicators for test execution

This design creates a professional, developer-friendly environment optimized for component exploration, documentation, and testing workflows.