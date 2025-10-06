# Component Library Repository

## Overview

This is a modular component library system that combines Lit HTML templating with a React-based development interface. The project serves as both a component repository and an interactive documentation/testing platform for reusable UI components. Components are built using Lit HTML templates with SCSS styling, and the platform provides a developer-focused interface for previewing, testing, and managing these components.

## User Preferences

Preferred communication style: Simple, everyday language.

## Recent Changes

**October 2025 - Migrated from Handlebars to Lit HTML**
- Replaced all Handlebar templates (.hb files) with Lit HTML templates (.js files)
- Updated componentLoader to use import.meta.glob for static template imports
- Converted all component tests to work with Lit HTML's render function with jsdom support
- Implemented conditional attribute rendering using lit-html's ifDefined directive
- All components (label, teaser, container, list-view) now use Lit HTML for templating
- Templates are now plain JavaScript modules (not TypeScript) for Node/Vite compatibility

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
- Live preview of Lit HTML components with test data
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
- `template.js` - Lit HTML template function
- `ghost-template.js` - Optional loading state template (for applicable components)
- `default.scss` - Component styles
- `config.json` - Component metadata and settings
- `param-schema.json` - JSON Schema for component parameters
- `test-data.json` - Test fixtures for preview
- `readme.md` - Component documentation
- `onload.js` / `ondestroy.js` - Lifecycle hooks
- `test.js` - Mocha/Chai unit tests

**Design Rationale**: This structure separates concerns between templates (presentation using Lit HTML), schemas (validation), test data (examples), and documentation, making components self-contained and portable. Templates are JavaScript functions that return Lit HTML template results.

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
- Dynamic loading of component files from filesystem
- Component metadata includes ID, name, path, and description

**Lit HTML Integration**
- Template functions return Lit HTML TemplateResult objects
- Static template imports using import.meta.glob for Vite compatibility
- Conditional attribute rendering with ifDefined directive
- Support for dynamic elements using unsafeStatic from lit-html/static.js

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
- **Lit HTML** - Template engine for component rendering using tagged template literals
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