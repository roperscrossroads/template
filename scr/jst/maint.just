# Maintenance Commands - AI-Optimized System Template
# AI: Import in main justfile with: import './scr/jst/maint.just'

# Documentation
docs: # Generate documentation
    @echo "Generating documentation..."
    @if exist "requirements.txt" (sphinx-build -b html docs/ docs/_build/) else if exist "package.json" (npm run docs) else echo "Add your docs generation command here"

docs-serve: # Serve documentation locally
    @echo "Serving documentation..."
    @if exist "docs/_build/index.html" (start docs/_build/index.html) else echo "Generate docs first with: just docs"

docs-clean: # Clean generated documentation
    @echo "Cleaning documentation..."
    @powershell -Command "if (Test-Path 'docs/_build') { Remove-Item docs/_build -Recurse -Force }"

# Service analysis
analyze: # Generate service analysis with repomix
    @echo "Analyzing codebase structure..."
    @powershell -Command "Get-ChildItem srv -Directory | ForEach-Object { Write-Output \"Analyzing service: $($_.Name)\"; repomix $_.FullName --output \"$($_.FullName)/$($_.Name).xml\" --style xml }"
    @echo "Service analysis completed - check srv/{service}/{service}.xml files"

analyze-service service: # Analyze specific service
    @echo "Analyzing service: {{service}}..."
    @repomix srv/{{service}} --output srv/{{service}}/{{service}}.xml --style xml
    @echo "Analysis completed: srv/{{service}}/{{service}}.xml"

# System maintenance
health-check: # Comprehensive system health check
    @echo "=== System Health Check ==="
    @echo "Container status:"
    @{{c}} ps
    @echo ""
    @echo "Disk usage:"
    @just data-size
    @echo ""
    @echo "Service endpoints:"
    @echo "Add your health check endpoints here"

performance: # Show system performance metrics
    @echo "=== Performance Metrics ==="
    @echo "Memory usage:"
    @powershell -Command "Get-Process | Where-Object {$_.ProcessName -like '*docker*' -or $_.ProcessName -like '*podman*'} | Sort-Object WorkingSet -Descending | Select-Object -First 10 | Format-Table ProcessName, @{Name='Memory(MB)';Expression={[math]::Round($_.WorkingSet/1MB,2)}}"
    @echo ""
    @echo "Container resource usage:"
    @docker stats --no-stream --format "table {{ "{{" }}.Name}}\t{{ "{{" }}.CPUPerc}}\t{{ "{{" }}.MemUsage}}"

# Cleanup operations
cleanup: # Clean up development artifacts
    @echo "Cleaning up development artifacts..."
    @just clean-temp
    @just clean-logs
    @echo "Removing Python cache..."
    @powershell -Command "Get-ChildItem . -Recurse -Name '__pycache__' | Remove-Item -Recurse -Force"
    @powershell -Command "Get-ChildItem . -Recurse -Name '*.pyc' | Remove-Item -Force"
    @echo "Cleanup completed"

deep-clean: # Deep clean including containers and volumes
    @echo "WARNING: This will remove all containers and volumes!"
    @echo "Press Ctrl+C to cancel, or Enter to continue..."
    @pause
    @just cleanup
    @just clean
    @echo "Deep clean completed"

# Update operations
update-deps: # Update all dependencies
    @echo "Updating dependencies..."
    @if exist "requirements.txt" (pip install -r requirements.txt --upgrade) else if exist "package.json" (npm update) else echo "Add your dependency update command here"

update-tools: # Update development tools
    @echo "Updating development tools..."
    @pip install ruff mypy pytest --upgrade
    @echo "Tools updated"

# Security maintenance
security-scan: # Run security scans
    @echo "Running security scans..."
    @just security
    @echo "Checking for outdated packages..."
    @if exist "requirements.txt" (pip list --outdated) else if exist "package.json" (npm outdated) else echo "Add your outdated package check here"

# Migration helpers
migrate-structure: # Help migrate to token-efficient structure
    @echo "Migration helpers for token-efficient structure:"
    @echo "Template already uses token-efficient names:"
    @echo "srv/ (microservices), lib/ (libraries), scr/ (scripts), test/ (tests)"
    @echo "Use this template structure for new projects"

migrate-rename old new: # Rename directory and update references
    @echo "Migrating {{old}} to {{new}}..."
    @if exist "{{old}}" (ren "{{old}}" "{{new}}")
    @echo "Directory renamed. Update file references manually."

# AI Breadcrumb: Use these commands for regular system maintenance
# AI: Customize health checks and performance monitoring for your srv/ services
