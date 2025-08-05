# Additional Maintenance Commands - AI-Optimized System Template
# AI: Import in main justfile with: import './scr/jst/maint2.just'

# Advanced monitoring
monitor: # Real-time system monitoring
    @echo "Starting real-time monitoring (Ctrl+C to stop)..."
    @powershell -Command "while ($true) { Clear-Host; Write-Output '=== System Monitor ==='; Get-Date; Write-Output ''; docker stats --no-stream --format 'table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}\t{{.NetIO}}'; Start-Sleep 5 }"

log-watch service="": # Watch logs in real-time
    @echo "Watching logs for {{service}}..."
    @if "{{service}}" == "" ({{c}} logs -f) else ({{c}} logs -f {{service}})

resource-alert: # Check for resource usage alerts
    @echo "Checking resource usage alerts..."
    @powershell -Command "$processes = Get-Process | Where-Object {$_.WorkingSet -gt 500MB}; if ($processes) { Write-Output 'HIGH MEMORY USAGE ALERT:'; $processes | Format-Table ProcessName, @{Name='Memory(MB)';Expression={[math]::Round($_.WorkingSet/1MB,2)}} } else { Write-Output 'No high memory usage detected' }"

# Container operations
container-shell service: # Access container shell
    @echo "Accessing shell for {{service}}..."
    @{{c}} exec -it {{service}} /bin/bash || {{c}} exec -it {{service}} /bin/sh

container-inspect service: # Inspect container details
    @echo "Inspecting container {{service}}..."
    @docker inspect $({{c}} ps -q --filter "name={{service}}")

container-stats: # Detailed container statistics
    @echo "=== Container Statistics ==="
    @docker system df
    @echo ""
    @echo "=== Container Details ==="
    @{{c}} ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}\t{{.Size}}"

# Network operations
network-test: # Test network connectivity between services
    @echo "Testing network connectivity..."
    @echo "Add your service-to-service network tests here"
    @echo "Example: curl http://service-a:5001/health"

port-check: # Check which ports are in use
    @echo "Checking port usage..."
    @netstat -an | findstr LISTENING

network-inspect: # Inspect Docker networks
    @echo "=== Docker Networks ==="
    @docker network ls
    @echo ""
    @echo "=== Network Details ==="
    @for /f "tokens=1" %i in ('docker network ls --format "{{.Name}}"') do @if not "%i"=="NETWORK" docker network inspect %i --format "{{.Name}}: {{range .IPAM.Config}}{{.Subnet}}{{end}}"

# File system operations
disk-usage: # Detailed disk usage analysis
    @echo "=== Disk Usage Analysis ==="
    @powershell -Command "Get-ChildItem . -Directory | ForEach-Object { $size = (Get-ChildItem $_.FullName -Recurse -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum; if ($size) { Write-Output \"$($_.Name): $([math]::Round($size/1MB, 2)) MB\" } else { Write-Output \"$($_.Name): 0 MB\" } } | Sort-Object { [double]($_ -split ': ')[1].Replace(' MB','') } -Descending"

find-large-files: # Find large files in project
    @echo "Finding large files (>10MB)..."
    @powershell -Command "Get-ChildItem . -Recurse -File -ErrorAction SilentlyContinue | Where-Object {$_.Length -gt 10MB} | Sort-Object Length -Descending | Select-Object -First 20 | Format-Table Name, @{Name='Size(MB)';Expression={[math]::Round($_.Length/1MB,2)}}, FullName"

clean-docker: # Clean Docker system
    @echo "Cleaning Docker system..."
    @docker system prune -f
    @docker volume prune -f
    @echo "Docker cleanup completed"

# Process management
kill-processes pattern: # Kill processes matching pattern
    @echo "Killing processes matching: {{pattern}}"
    @powershell -Command "Get-Process -Name '*{{pattern}}*' -ErrorAction SilentlyContinue | Stop-Process -Force"
    @echo "Processes killed"

process-tree: # Show process tree
    @echo "=== Process Tree ==="
    @powershell -Command "Get-WmiObject -Class Win32_Process | Select-Object ProcessId, ParentProcessId, Name, CommandLine | Format-Table -AutoSize"

# Environment checks
env-check: # Check environment variables and configuration
    @echo "=== Environment Check ==="
    @echo "Docker version:"
    @docker --version
    @echo ""
    @echo "Docker Compose version:"
    @docker-compose --version
    @echo ""
    @echo "Available environment files:"
    @if exist ".env" (echo ".env found") else (echo ".env not found")
    @if exist "conf/dev/example.env" (echo "conf/dev/example.env found") else (echo "conf/dev/example.env not found")

deps-check: # Check for missing dependencies
    @echo "=== Dependencies Check ==="
    @if exist "requirements.txt" (echo "Python requirements.txt found" && python -m pip check) else (echo "No requirements.txt")
    @if exist "package.json" (echo "package.json found" && npm ls --depth=0) else (echo "No package.json")

# Git operations
git-status-all: # Comprehensive git status
    @echo "=== Git Status ==="
    @git status --porcelain
    @echo ""
    @echo "=== Untracked files ==="
    @git ls-files --others --exclude-standard
    @echo ""
    @echo "=== Recent commits ==="
    @git log --oneline -10

git-cleanup: # Clean git repository
    @echo "Cleaning git repository..."
    @git gc --prune=now
    @git remote prune origin
    @echo "Git cleanup completed"

# Backup verification
verify-backups: # Verify backup integrity
    @echo "Verifying backup integrity..."
    @powershell -Command "if (Test-Path 'dat/backups') { Get-ChildItem dat/backups/*.zip | ForEach-Object { Write-Output \"Checking: $($_.Name)\"; try { Add-Type -AssemblyName System.IO.Compression.FileSystem; [System.IO.Compression.ZipFile]::OpenRead($_.FullName).Dispose(); Write-Output \"✓ Valid\" } catch { Write-Output \"✗ Corrupted\" } } } else { Write-Output 'No backups directory found' }"

backup-rotation: # Rotate old backups
    @echo "Rotating backups (keeping last 5)..."
    @powershell -Command "if (Test-Path 'dat/backups') { Get-ChildItem dat/backups/*.zip | Sort-Object LastWriteTime -Descending | Select-Object -Skip 5 | Remove-Item -Force; Write-Output 'Backup rotation completed' } else { Write-Output 'No backups to rotate' }"

# Line ending management
normalize-line-endings: # Normalize all files to LF (Unix line endings)
    @echo "Normalizing line endings to LF..."
    @git add --renormalize .
    @echo "Line endings normalized. Commit to save changes."

check-line-endings: # Check files for CRLF line endings
    @echo "Checking for CRLF line endings..."
    @git ls-files -z | xargs -0 file | grep -E "(CRLF|text.*carriage)" || echo "✓ All files use LF line endings"

# AI Breadcrumb: Extended maintenance commands for advanced system management
# AI: Use these for deep system analysis and troubleshooting
