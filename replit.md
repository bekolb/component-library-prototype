# Component Library Repository

## Overview

This is a modular component library system that combines Lit web components with a React-based development interface. The project serves as both a component repository and an interactive documentation/testing platform for reusable UI components. Components are built using Lit (a lightweight library for web components) with TypeScript and SCSS styling, and the platform provides a developer-focused interface for previewing, testing, and managing these components.

## User Preferences

Preferred communication style: Simple, everyday language.

## System Architecture

### Frontend Architecture

**React SPA with Vite**
- Single-page application built with React and TypeScript
- Vite as the build tool and development server
- Wouter for lightweight client-side routing
- TanStack Query for data fetching and caching

**Design System**
- Radix UI primitives for accessible component foundations
- Tailwind CSS for styling with custom design tokens
- shadcn/ui component library (New York style variant)
- Dark mode as primary theme with optional light mode
- Developer-focused design inspired by VS Code, GitHub UI, and Linear

**Component Viewer Interface**
- Live preview of Lit web components with test data
- Tabbed interface showing preview, source code, documentation
- Syntax highlighting with Prism.js
- Component selection sidebar with categorization

### Backend Architecture

**Express.js Server**
- Minimal REST API serving static component files
- Development middleware with Vite integration
- Static file serving for component assets (templates, styles, tests)
- Manifest-based component discovery system

**Component Structure**
Each component follows a standardized directory structure:
- `component.ts` - Lit web component implementation (TypeScript)
- `template.hb` - Legacy Handlebars template (maintained for backward compatibility)
- `default.scss` - Component styles (converted to CSS and embedded in Lit component)
- `config.json` - Component metadata and settings (includes `useLit: true` flag)
- `param-schema.json` - JSON Schema for component parameters
- `test-data.json` - Test fixtures for preview
- `readme.md` - Component documentation
- `onload.js` / `ondestroy.js` - Lifecycle hooks (mapped to Lit lifecycle methods)
- `test.js` - Mocha/Chai unit tests

**Design Rationale**: The Lit architecture provides standards-based web components with reactive properties, scoped styling, and TypeScript support. Components are self-contained custom elements that can be used in any framework or vanilla JavaScript context.

### Data Storage

**In-Memory Storage**
- Simple `MemStorage` class for user data
- No persistent database in current implementation
- User management with basic CRUD operations
- Designed to be replaceable with database-backed storage

**Database Schema (Drizzle ORM)**
- Drizzle ORM configured for PostgreSQL via Neon
- Schema defined with users table (id, username, password)
- Schema validation using Zod
- Migration support through drizzle-kit

**Design Note**: The application includes database infrastructure (Drizzle configuration, schema definitions) but currently uses in-memory storage. This allows for future database integration without architectural changes.

### Component System

**Manifest-Based Discovery**
- `manifest.json` defines all available components and libraries
- Dynamic loading of component modules from filesystem
- Component metadata includes ID, name, path, description, and `useLit` flag

**Lit Web Components Integration**
- Custom element registration with TypeScript decorators
- Reactive properties with `@property` decorator
- Dynamic import of component modules at runtime
- Factory functions for creating component instances programmatically
- Lifecycle hooks mapped to Lit's `connectedCallback` and `disconnectedCallback`
- Scoped styles using Lit's `static styles` with CSS

**Legacy Handlebars Support**
- Handlebars templates maintained for backward compatibility
- Custom helper registration (e.g., `eq` for equality checks)
- Components automatically use Lit if `useLit` flag is set in config

**Testing Infrastructure**
- Mocha test framework with Chai assertions
- Test data fixtures in JSON format
- Component-specific test suites
- Test execution integration (planned feature based on UI)

### Authentication & Authorization

Currently minimal authentication implementation:
- Basic user schema with username/password
- Session management infrastructure (connect-pg-simple)
- No active authentication routes in current codebase

**Future Consideration**: Authentication appears to be scaffolded but not fully implemented. Session middleware and user storage are present but not actively used.

## External Dependencies

### UI Component Libraries
- **Radix UI** - Headless UI primitives for accessibility
- **shadcn/ui** - Pre-built component library built on Radix
- **Lucide React** - Icon library

### Styling & Theming
- **Tailwind CSS** - Utility-first CSS framework
- **class-variance-authority** - Component variant management
- **Prism.js** - Syntax highlighting for code blocks

### Templating & Validation
- **Lit** - Lightweight library for web components with reactive templating
- **Handlebars** - Legacy template engine (maintained for backward compatibility)
- **JSON Schema / AJV** - Schema validation
- **Zod** - TypeScript-first schema validation

### Database & ORM
- **Drizzle ORM** - TypeScript ORM for PostgreSQL
- **@neondatabase/serverless** - Serverless PostgreSQL driver
- **connect-pg-simple** - PostgreSQL session store

### Development Tools
- **Vite** - Build tool and dev server
- **@replit/vite-plugin-*** - Replit-specific development plugins
- **esbuild** - JavaScript bundler for production

### State Management
- **TanStack Query** - Server state management and caching
- **React Hook Form** - Form state management
- **@hookform/resolvers** - Schema validation for forms

### Testing
- **Mocha** - Test framework
- **Chai** - Assertion library

### Fonts
- Google Fonts: DM Sans, Fira Code, Geist Mono, Architects Daughter (loaded via CDN)