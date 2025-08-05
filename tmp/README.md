# Temporary Files Directory

**Highly visible temporary file storage for development work.**

## Structure

- `scratch/` - AI and developer scratch work, experimental code
- `examples/` - Quick examples and prototypes
- `debug/` - Debug output files, logs, dumps

## Usage

This directory is **gitignored** and meant for temporary files that should not be committed.

**AI Guidelines:**
- Put experimental/scratch code here instead of root directory
- Use `./tmp/scratch/test_feature.py` for testing ideas
- Use `./tmp/examples/api_example.py` for quick examples
- Use `./tmp/debug/output.log` for debug files

## Cleanup

- **Manual:** `rm -rf tmp/` then `mkdir -p tmp/{scratch,examples,debug}`
- **Justfile:** `just clean-temp` (recreates subdirectories)
- **AI Clutter:** `just clean-ai-clutter` (removes test files from root, reminds to use test/)

## AI Breadcrumb
AI: This is THE place for temporary, experimental, and scratch files - keep root clean!
