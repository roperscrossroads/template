# AI Breadcrumbs - Strategic Code Comments for AI Assistance

## Purpose

This document explains our practice of embedding strategic comments ("breadcrumbs") in our codebase specifically to guide AI assistants. These comments serve as inline documentation that helps AI understand our architectural decisions, avoid anti-patterns, and maintain consistency with our development policies.

## Why Breadcrumbs?

1. **Prevent Anti-Pattern Reintroduction** - Explicitly mark what NOT to do
2. **Reinforce Architecture** - Clarify boundaries and design decisions at the point of implementation
3. **Reduce AI Confusion** - Provide context exactly where AI might make wrong assumptions
4. **Document Non-Obvious Decisions** - Explain the "why" behind specific implementations
5. **Policy Enforcement** - Embed policy reminders where they're most relevant

## Types of Breadcrumbs

### 1. Anti-Pattern Warnings
Mark code patterns that should never be used, with explanations.

```python
# WARNING: ANTI-PATTERN - DO NOT USE MEMORY FALLBACKS
# This violates our NO-MORE-MOCK-DATA-OR-FALLBACKS policy
# Services must fail hard when database is unavailable, not hide failures
```

### 2. Architecture Boundaries
Clarify what type of component this is and its constraints.

```python
# ARCHITECTURE: This is a library, not a service
# lib/ = imported code, srv/ = run independently with APIs
# Do not add service endpoints or standalone functionality here
```

### 3. Decision Documentation
Explain non-obvious implementation choices.

```python
# DECISION: Using descriptive chunk IDs instead of hashes
# FORMAT: {file_path}:{name}:{line}:{file_hash}
# WHY: Human-readable for debugging, file_hash ensures uniqueness
```

### 4. Common Mistake Prevention
Warn about mistakes that developers (or AI) commonly make.

```python
# COMMON MISTAKE: Don't import from srv/ here
# This creates circular dependencies - use HTTP endpoints instead
```

### 5. Policy Reminders
Embed policy requirements at relevant locations.

```python
# POLICY: No emojis in code (Windows compatibility issues)
# POLICY: Fail hard on errors, no silent failures
# See: START.md for full policy list
```

### 6. Integration Points
Document how components should interact.

```python
# INTEGRATION: Use environment variables for service URLs
# NEVER hardcode localhost - use container service names
# Example: os.getenv('VECTOR_SERVICE_URL', 'http://vector-service:5005')
```

## Best Practices

1. **Be Specific** - Reference exact files, policies, or patterns
2. **Include Examples** - Show both wrong and right approaches
3. **Link to Documentation** - Reference relevant docs (START.md, README.md, etc.)
4. **Keep It Concise** - Balance clarity with token efficiency
5. **Update When Needed** - Keep breadcrumbs current with architecture changes

## Examples in Our Codebase

### Memory Fallback Anti-Pattern
- **Location**: `srv/{service}/service.py` (example locations)
- **Purpose**: Prevent reintroduction of memory-based fallbacks that hide database failures
- **Policy**: NO-MORE-MOCK-DATA-OR-FALLBACKS

### Service URL Configuration
- **Location**: Service configuration files
- **Purpose**: Ensure proper containerized service communication
- **Pattern**: Environment variables with container service name defaults

## ROI Justification

While breadcrumbs consume tokens, they provide significant value:

1. **Reduced Debugging Time** - AI makes fewer architectural mistakes
2. **Consistency** - Multiple AI sessions maintain the same patterns
3. **Knowledge Preservation** - Architectural decisions are documented inline
4. **Error Prevention** - Stops problems before they happen
5. **Onboarding** - New AI assistants (or developers) understand constraints immediately

The token cost is minimal compared to the time saved avoiding and fixing violations of architectural principles.

## Contributing

When adding new breadcrumbs:

1. Check if a similar breadcrumb already exists
2. Follow the format patterns above
3. Reference relevant documentation
4. Consider adding an entry to this file for significant patterns
5. Keep the tone instructive, not prescriptive

Remember: These breadcrumbs are for AI assistants that will work on this codebase in the future, including yourself using AI tools. Make them clear, actionable, and valuable.
