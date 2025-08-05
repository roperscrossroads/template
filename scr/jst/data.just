# Data Management Commands - AI-Optimized System Template
# AI: Import in main justfile with: import './scr/jst/data.just'

# Backup operations
backup: # Backup persistent data
    @echo "Creating backup..."
    @powershell -Command "New-Item -ItemType Directory -Force -Path 'dat/backups'" > $null
    @powershell -Command "$timestamp = Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'; Compress-Archive -Path 'dat/logs','dat/uploads' -DestinationPath \"dat/backups/backup_$timestamp.zip\" -Force"
    @echo "Backup created in dat/backups/"

backup-db: # Backup database
    @echo "Backing up database..."
    @{{c}} exec postgres pg_dump -U template_user template_db > dat/backups/db_backup_$(powershell -Command "Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'").sql
    @echo "Database backup created"

backup-full: # Full system backup
    @echo "Creating full system backup..."
    @just backup
    @just backup-db
    @echo "Full backup completed"

# Restore operations
restore: # Restore from backup
    @echo "Available backups:"
    @powershell -Command "Get-ChildItem dat/backups/*.zip | Sort-Object LastWriteTime -Descending | Select-Object -First 5 | Format-Table Name, LastWriteTime"
    @echo "Specify backup file with: just restore-file <filename>"

restore-file file: # Restore specific backup file
    @echo "Restoring from {{file}}..."
    @powershell -Command "Expand-Archive -Path 'dat/backups/{{file}}' -DestinationPath 'dat/' -Force"
    @echo "Restore completed"

restore-db file: # Restore database from file
    @echo "Restoring database from {{file}}..."
    @{{c}} exec -T postgres psql -U template_user -d template_db < dat/backups/{{file}}
    @echo "Database restore completed"

# Data cleanup
clean-logs: # Clean old log files
    @echo "Cleaning old logs..."
    @powershell -Command "Get-ChildItem dat/logs/*.log -Recurse | Where-Object {$_.LastWriteTime -lt (Get-Date).AddDays(-7)} | Remove-Item -Force"
    @echo "Old logs cleaned"

clean-backups: # Clean old backups (keep last 10)
    @echo "Cleaning old backups..."
    @powershell -Command "Get-ChildItem dat/backups/*.zip | Sort-Object LastWriteTime -Descending | Select-Object -Skip 10 | Remove-Item -Force"
    @echo "Old backups cleaned"

clean-temp: # Clean temporary files
    @echo "Cleaning temporary files..."
    @powershell -Command "if (Test-Path 'tmp') { Get-ChildItem tmp -Recurse | Remove-Item -Force -Recurse; New-Item -ItemType Directory -Force -Path 'tmp/scratch','tmp/examples','tmp/debug' > $null }"
    @echo "Temporary files cleaned, directories recreated"

clean-ai-clutter: # Clean AI-generated test files from root
    @echo "Cleaning AI clutter from root..."
    @powershell -Command "Get-ChildItem . -Name 'test_*','*_test.*','temp_*','scratch_*','example_*','debug_*' | Remove-Item -Force -ErrorAction SilentlyContinue"
    @echo "AI clutter cleaned (use test/ for tests, tmp/ for scratch work)"

# Data monitoring
data-size: # Show data directory sizes
    @echo "Data directory sizes:"
    @powershell -Command "Get-ChildItem dat -Directory | ForEach-Object { $size = (Get-ChildItem $_.FullName -Recurse | Measure-Object -Property Length -Sum).Sum / 1MB; Write-Output \"$($_.Name): $([math]::Round($size, 2)) MB\" }"

data-status: # Show data status
    @echo "=== Data Status ==="
    @just data-size
    @echo ""
    @echo "Recent backups:"
    @powershell -Command "Get-ChildItem dat/backups/*.zip -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 3 | Format-Table Name, LastWriteTime"

# Database operations
db-reset: # Reset database (WARNING: destructive)
    @echo "WARNING: This will destroy all database data!"
    @echo "Press Ctrl+C to cancel, or Enter to continue..."
    @pause
    @{{c}} down postgres
    @powershell -Command "docker volume rm autobuild_postgres_data -Force"
    @{{c}} up -d postgres
    @echo "Database reset completed"

db-shell: # Access database shell
    @{{c}} exec postgres psql -U template_user -d template_db

# AI Breadcrumb: Use backup/restore for data safety in development
# AI: Adjust database commands based on your actual srv/ service names
