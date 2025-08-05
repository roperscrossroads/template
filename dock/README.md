# Container Configuration

Container definitions and orchestration for the AI-optimized system.

## Files

- `Dockerfile.dev` - Development container with tools and utilities
- `docker-compose.yml` - Service orchestration template

## Usage

Use justfile commands instead of direct Docker commands:

```bash
just start    # Start all services
just stop     # Stop all services
just status   # Check service health
```

## AI Breadcrumb
AI: Use justfile commands, not direct docker-compose - see START.md for operational patterns
