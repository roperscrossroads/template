# AI-Optimized System Template - Start Guide

## System Overview

This template provides a foundation for building AI-optimized systems with clear context management and operational transparency.

## Architecture

The system follows a microservices pattern with standardized structure and documentation:

- **Services**: Independent, deployable components with their own APIs
- **Libraries**: Shared code, data models, and utilities used BY services
- **Templates**: Each service follows consistent patterns for AI navigation

### Example Services Structure:
```
srv/
├── service-name/
│   ├── interface.py     # AI entry point - contracts only
│   ├── SUMMARY.md      # Function signatures, dependencies
│   ├── service-name.xml # Full context (repomix generated)
│   └── impl/           # Implementation details
```

### Libraries vs Services

**`./srv/`** = Independent, deployable microservices with their own APIs
**`./lib/`** = Shared code, data models, and utilities used BY services

**Libraries that should stay as libraries:**
- **`database/`** - Pure shared data models and utilities, no independent service logic
- **`interfaces/`** - Cross-service interface definitions, exactly what libraries are for
- **`clients/`** - Client wrappers for service communication
- **`integration/`** - Cross-service orchestration logic
- **`utils/`** - Generic utilities used across services

The distinction: if it runs as its own process with an API, it's a service. If it's imported and used by other components, it's a library.

### Data Schema (Single Source of Truth)

**Schema is defined in code, not migrations:**
- **Location**: `./lib/database/models/`
- **Pattern**: One model file per domain (e.g., `users.py`, `content.py`, `system.py`)

**Important Notes:**
- **NO MIGRATIONS**: Schema changes happen in code, not SQL files
- **Fresh Start**: Use `just clean` then restart - auto-creates from models
- **Column Changes**: Update the model, drop DB, restart - no migration needed
- **Source of Truth**: Always check models in `lib/database/models/` for current schema

## Project Commands

Use the justfile for all operations:

### Core Operations
- `just start` - Start all containerized services
- `just stop` - Stop all services
- `just status` - Check all service health
- `just logs <service>` - View service logs
- `just restart <service>` - Restart specific service

### Data Management
- `just clean` - Clean all data and containers for fresh start
- `just backup` - Backup persistent data
- `just restore` - Restore from backup

### Development
- `just dev-shell` - Enter development container
- `just test` - Run test suite
- `just lint` - Run code quality checks

## Critical Policies

### 1. NO-MORE-MOCK-DATA-OR-FALLBACKS Policy

**Zero tolerance for fake data, mock responses, or fallback patterns.**

- Services must fail hard and visibly when real data unavailable
- Never add mock data, fallback responses, or fake success patterns
- Real errors lead to real fixes; fake data leads to fake progress
- **Rule: BROKEN AND VISIBLE > WORKING WITH FAKE DATA**

### 2. STANDARDS Compliance

**AI context optimization principles:**

- ≤8-10 files per component root directory
- ≤3000 lines total per component
- Predictable structure across all services
- Interface-first design with implementation in subfolders
- **Never use emojis in code files** (Windows compatibility issues)
- **Fail hard on errors** - no silent failures or fallbacks

## Service Documentation

Each service has standardized documentation in its directory:

**Quick Reference**: `srv/{service}/SUMMARY.md` - Function signatures and dependencies
**Complete Context**: `srv/{service}/{service}.xml` - Full implementation for AI analysis (parse with repomix)
**API Contracts**: `srv/{service}/interface.py` - Data models and interfaces

**Documentation Pattern:**
```
srv/my-service/
├── SUMMARY.md        # Quick reference for AI
├── my-service.xml    # Full context (generated)
├── interface.py      # API contracts
└── impl/            # Implementation details
```

**Complete Documentation Index**: [docs/services/README.md](./docs/services/README.md)

## Key File Locations

- **Service Summaries:** `./srv/{service-name}/SUMMARY.md`
- **Service XML (Complete):** `./srv/{service-name}/{service-name}.xml`
- **Service Documentation Index:** `./docs/services/README.md`
- **Project Commands:** `./justfile`
- **Development Standards:** `./dev/notes/STANDARDS.md`
- **Core Policies:** `./START.md` and `./BREADCRUMBS.md`

## Quick Start

1. **Start the system:** `just start`
2. **Check status:** `just status`
3. **View logs:** `just logs <service-name>`
4. **Run tests:** `just test`
5. **Access debug interface:** Check justfile for debug endpoints

## Directory Structure

```
├── srv/              # Independent microservices
├── lib/              # Shared code and utilities
├── scr/              # Automation and tooling
├── docs/             # Documentation
├── test/             # Test suites
├── dat/              # Persistent data
│   ├── backups/      # Data backups
│   ├── logs/         # Application logs
│   └── uploads/      # User uploads
├── conf/             # Configuration templates
│   ├── dev/          # Development configs
│   └── prod/         # Production configs
├── dock/             # Container definitions
├── tmp/              # Temporary files (gitignored, highly visible)
│   ├── scratch/      # AI scratch work
│   ├── examples/     # Quick examples
│   └── debug/        # Debug files
├── dev/              # Development tools
│   ├── tools/        # Development utilities
│   └── notes/        # Development documentation
└── justfile          # Command center
```

## AI Context Strategy

When working with this system:

1. **Start with service summaries** at `srv/{service}/SUMMARY.md` for quick function reference
2. **Use Repomix MCP functions** to efficiently parse service XML files:
   - `mcp__repomix__pack_codebase()` - Generate fresh service analysis
   - `mcp__repomix__grep_repomix_output()` - Search for patterns like `"def |async def |class "`
   - `mcp__repomix__read_repomix_output()` - Read specific file sections
3. **Use justfile commands** for all operations
4. **Follow NO-MORE-MOCK-DATA-OR-FALLBACKS** - fail hard, no fake data
5. **Maintain STANDARDS.md compliance** - keep components focused and predictable
6. **Check service health** before debugging issues

### Available Tooling for AI Assistants

**ALWAYS check what tools you have available before starting work:**

- **MCP Repomix**: Advanced codebase analysis and search (`mcp__repomix__*`)
- **Sequential Thinking**: Complex problem solving (`mcp__mcp-sequentialthinking-tools__*`)
- **Standard Tools**: Read, Edit, MultiEdit, Bash, Grep, Glob, WebFetch, etc.
- **Code Summarization**: File and directory summarization (`mcp__code-summarizer__*`)

**Tool Selection Strategy:**
- Use **Task tool** for complex searches requiring multiple rounds
- Use **Sequential Thinking** for multi-step problem solving
- Use **Repomix** for large-scale codebase analysis
- Use **justfile commands** instead of direct service manipulation

**Modern CLI Tools Available:** `rg`, `eza`, `http`, `jq`, `fd`, `bat`, `fzf`

**Prefer modern tools**: Use `rg` over `grep`, `eza` over `ls`, `http` over `curl` when appropriate

### XML Parsing Patterns for AI:
- **Functions**: `"def |async def "` with `contextLines: 1`
- **Classes**: `"class.*Service|class.*Manager"`
- **Dependencies**: `"from lib|from srv|import requests"`
- **API Routes**: `"@app\.|@router\."`

This gives you complete context about the system architecture, available services, operational commands, and critical development policies.

## AI Guidelines for Clean Development

**Temporary Files:** Always use `./tmp/` directory - highly visible in root for easy cleanup
- **Scratch work:** `./tmp/scratch/` for experimental code
- **Examples:** `./tmp/examples/` for quick examples
- **Debug files:** `./tmp/debug/` for debugging output

**Tests:** Always use `test/` directory, never put test files in root
**Documentation:** Use `docs/` for permanent docs, `tmp/examples/` for temporary examples

**AI Breadcrumbs:**
```python
# AI: Put temporary/scratch files in ./tmp/ directory
# AI: Use ./tmp/scratch/ for experimental code
# AI: Tests go in test/, not root
```

## Testing and Debugging

### Common Debugging Patterns
1. **Service not responding**: Check `just status` and `just logs <service>`
2. **Data issues**: Check database connections and data integrity
3. **Integration failures**: Verify service-to-service communication
4. **Performance problems**: Monitor resource usage and bottlenecks

### Debug Commands
```bash
# Check system health
just status

# View service logs
just logs <service-name>

# Run tests
just test

# Clean restart
just clean && just start
```

### Development Workflow
1. Use `just start` to start all services
2. Check `just status` to verify everything is running
3. Use `just logs <service>` to troubleshoot issues
4. Use `just test` to run test suites
5. Use `just clean` for fresh start when needed

### Service Endpoints Template
Document your service endpoints here following this pattern:

| Service | Port | Health Check | Key Endpoints |
|---------|------|--------------|---------------|
| **service-name** | 5001 | `GET /health` | Document your endpoints |

### External Dependencies Template
| Service | Port | Access | Purpose |
|---------|------|--------|---------|
| **Database** | 5432 | Internal/External | Your database |
| **Cache** | 6379 | Internal | Your cache |
