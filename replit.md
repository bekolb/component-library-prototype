# Component Library Repository

## Overview

This is a modular component library system that combines Handlebars templating with a React-based development interface. The project serves as both a component repository and an interactive documentation/testing platform for reusable UI components. Components are built using Handlebars templates with SCSS styling, and the platform provides a developer-focused interface for previewing, testing, and managing these components.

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
- Live preview of Handlebars components with test data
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
- `template.hb` - Handlebars template
- `ghost-template.hb` - Optional loading state template
- `default.scss` - Component styles
- `config.json` - Component metadata and settings
- `param-schema.json` - JSON Schema for component parameters
- `test-data.json` - Test fixtures for preview
- `readme.md` - Component documentation
- `onload.js` / `ondestroy.js` - Lifecycle hooks
- `test.js` - Mocha/Chai unit tests

**Design Rationale**: This structure separates concerns between templates (presentation), schemas (validation), test data (examples), and documentation, making components self-contained and portable.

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

**Handlebars Integration**
- Custom helper registration (e.g., `eq` for equality checks)
- Template compilation and rendering on the client
- Support for nested components and partials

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
- **Handlebars** - Template engine for component rendering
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