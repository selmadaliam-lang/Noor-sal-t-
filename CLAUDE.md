# CLAUDE.md - AI Assistant Guide for Noor-sal-t-

> This file provides context and guidelines for AI assistants (like Claude) working on this repository.

## Project Overview

**Repository:** Noor-sal-t-
**Status:** New/Initial Setup
**Primary Language:** TBD (not yet established)

This repository is in its initial stages. The project structure, technology stack, and conventions will be established as development progresses.

---

## Current Repository Structure

```
Noor-sal-t-/
├── CLAUDE.md          # AI assistant guidelines (this file)
└── README.md          # Project description
```

As the project grows, update this section to reflect the current structure.

---

## Development Workflow

### Git Workflow

1. **Branch Naming Convention:**
   - Feature branches: `feature/<description>`
   - Bug fixes: `fix/<description>`
   - Documentation: `docs/<description>`
   - AI session branches: `claude/<session-id>`

2. **Commit Messages:**
   - Use clear, descriptive commit messages
   - Start with a verb in imperative mood (Add, Fix, Update, Remove, Refactor)
   - Keep the first line under 72 characters
   - Example: `Add user authentication module`

3. **Pull Requests:**
   - Provide a clear description of changes
   - Reference any related issues
   - Ensure all tests pass before requesting review

### Before Making Changes

1. **Read existing code** before modifying - understand context first
2. **Check for existing patterns** - follow established conventions
3. **Run tests** (when available) before and after changes
4. **Avoid over-engineering** - make only necessary changes

---

## Code Conventions

### General Principles

- **Simplicity:** Write clear, readable code
- **Consistency:** Follow existing patterns in the codebase
- **Security:** Never introduce vulnerabilities (XSS, SQL injection, etc.)
- **Documentation:** Add comments only where logic isn't self-evident

### File Organization (Guidelines)

When adding new files, follow these conventions:

| Directory | Purpose |
|-----------|---------|
| `src/` | Main source code |
| `tests/` | Test files |
| `docs/` | Documentation |
| `scripts/` | Build/utility scripts |
| `config/` | Configuration files |

---

## Testing

*Testing framework not yet configured.*

When tests are added:
- Run all tests before committing
- Add tests for new features
- Maintain test coverage for critical paths

---

## Building & Running

*Build process not yet configured.*

Document build commands here when established:

```bash
# Install dependencies
# <command>

# Run development server
# <command>

# Build for production
# <command>

# Run tests
# <command>
```

---

## Important Files

| File | Purpose |
|------|---------|
| `README.md` | Project overview and setup instructions |
| `CLAUDE.md` | AI assistant guidelines (this file) |

Add important files here as the project grows (e.g., config files, entry points).

---

## AI Assistant Guidelines

### Do's

- Read files before modifying them
- Follow existing code patterns and conventions
- Make minimal, focused changes
- Write clear commit messages
- Update documentation when making significant changes
- Ask for clarification when requirements are unclear

### Don'ts

- Don't add features beyond what was requested
- Don't refactor code unnecessarily
- Don't add excessive comments or documentation
- Don't create files unless absolutely necessary
- Don't introduce security vulnerabilities
- Don't guess at unclear requirements

### When Working on This Project

1. **Explore first:** Understand the codebase structure before making changes
2. **Plan changes:** Use todo lists for complex multi-step tasks
3. **Verify changes:** Test your modifications when possible
4. **Commit frequently:** Make atomic commits with clear messages
5. **Update CLAUDE.md:** Keep this file current as the project evolves

---

## Project-Specific Notes

*Add project-specific context, gotchas, or important notes here as they are discovered.*

---

## Changelog

| Date | Change |
|------|--------|
| 2026-01-30 | Initial CLAUDE.md created |

---

*This file should be updated as the project evolves. AI assistants should refer to this document for context and guidelines when working on this repository.*
