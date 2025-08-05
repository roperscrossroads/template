# AI-Optimized System Template - Command Center
#
# AI ASSISTANT: Start here for ALL operations. If unsure, check START.md
# ARCHITECTURE: Microservices with standardized structure and AI-friendly documentation
# KEY POLICIES: NO-MORE-MOCK-DATA-OR-FALLBACKS - fail hard, fix fast
# NEVER: Add mock data, fallback patterns, or fake responses
# ALWAYS: Use these commands instead of manual operations

set shell := ["pwsh.exe", "-c"]

# Import specialized command modules (test, lint, format, backup, restore, docs)
import './scr/jst/dev.just'
import './scr/jst/data.just'
import './scr/jst/maint.just'

# Container configuration - customize for your project
b := "podman build -q -t project-dev -f dock/Dockerfile.dev . 2>$null || podman build -t project-dev -f dock/Dockerfile.dev ."
r := "podman run --rm -v \"" + justfile_directory() + ":/workspace\" -w /workspace project-dev"
c := "docker-compose -f dock/docker-compose.yml"

start:
    @{{c}} up -d
start-auto:
    @{{c}} up -d && echo "Add auto-start logic here"
stop:
    @{{c}} down
restart:
    @{{c}} down && {{c}} up -d
status:
    @{{c}} ps
health:
    @echo "Add your health check command here"
logs service="":
    @{{c}} logs {{service}}

clean: # Remove containers/volumes
    @{{c}} down -v
rebuild: # Quick rebuild
    @{{c}} down -v && {{c}} up -d --build

# Add your project-specific commands here
# register: # Register codebase
#     @python ./scr/system/register.py

dev-shell: # dev container
    @{{b}}; podman run -it --rm -v "{{justfile_directory()}}:/workspace" -w /workspace project-dev

help: # Show all commands with descriptions
    @just --list

# QUICK REFERENCE FOR AI ASSISTANTS:
# 1. System lifecycle: start → status → logs <service> → stop
# 2. Fresh start: clean → start → test
# 3. Debugging: status → logs <service> → health
# 4. Development: dev-shell → test → lint
# GOLDEN RULE: Real errors > Fake success. Let failures be visible!
