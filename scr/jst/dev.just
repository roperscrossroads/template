# Development Commands - AI-Optimized System Template
# AI: Import in main justfile with: import './scr/jst/dev.just'

# Testing and quality
test: # Run test suite
    @echo "Running tests..."
    @if exist "requirements.txt" (pytest test/) else if exist "package.json" (npm test) else echo "Add your test command here"

test-watch: # Run tests in watch mode
    @echo "Running tests in watch mode..."
    @if exist "requirements.txt" (pytest-watch test/) else if exist "package.json" (npm run test:watch) else echo "Add your test watch command here"

test-cov: # Run tests with coverage
    @echo "Running tests with coverage..."
    @if exist "requirements.txt" (pytest --cov=lib --cov=srv test/) else if exist "package.json" (npm run test:coverage) else echo "Add your coverage command here"

# Code quality
lint: # Run code quality checks
    @echo "Running linters..."
    @if exist "requirements.txt" (ruff check . && mypy .) else if exist "package.json" (npm run lint) else echo "Add your linting command here"

lint-fix: # Auto-fix linting issues
    @echo "Auto-fixing lint issues..."
    @if exist "requirements.txt" (ruff check . --fix) else if exist "package.json" (npm run lint:fix) else echo "Add your auto-fix command here"

format: # Format code
    @echo "Formatting code..."
    @if exist "requirements.txt" (ruff format .) else if exist "package.json" (npm run format) else echo "Add your formatting command here"

format-check: # Check code formatting
    @echo "Checking code format..."
    @if exist "requirements.txt" (ruff format . --check) else if exist "package.json" (npm run format:check) else echo "Add your format check command here"

# Type checking
typecheck: # Run type checking
    @echo "Running type checks..."
    @if exist "requirements.txt" (mypy lib/ srv/ test/) else if exist "package.json" (npm run typecheck) else echo "Add your typecheck command here"

# Security
security: # Run security checks
    @echo "Running security checks..."
    @if exist "requirements.txt" (bandit -r lib/ srv/) else if exist "package.json" (npm audit) else echo "Add your security scan command here"

# Development environment
dev-install: # Install development dependencies
    @echo "Installing dev dependencies..."
    @if exist "requirements-dev.txt" (pip install -r requirements-dev.txt) else if exist "package.json" (npm install --include=dev) else echo "Add your dev install command here"

dev-update: # Update development dependencies
    @echo "Updating dev dependencies..."
    @if exist "requirements-dev.txt" (pip install -r requirements-dev.txt --upgrade) else if exist "package.json" (npm update) else echo "Add your dev update command here"

# AI Breadcrumb: Use these commands for consistent development workflow
# AI: Customize commands based on your project's tech stack
