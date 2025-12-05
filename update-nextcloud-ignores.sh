#!/bin/bash

# Script to update Nextcloud sync-exclude.lst with standard ignore patterns
# Works on both macOS and Linux

set -e

# Determine the correct config path based on OS
if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    NC_CONFIG_DIR="$HOME/Library/Application Support/Nextcloud"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    # Linux
    NC_CONFIG_DIR="$HOME/.config/Nextcloud"
else
    echo "Unsupported operating system: $OSTYPE"
    exit 1
fi

SYNC_EXCLUDE_FILE="$NC_CONFIG_DIR/sync-exclude.lst"

# Check if Nextcloud config directory exists
if [ ! -d "$NC_CONFIG_DIR" ]; then
    echo "Error: Nextcloud config directory not found at: $NC_CONFIG_DIR"
    echo "Make sure Nextcloud client is installed and has been run at least once."
    exit 1
fi

# Backup existing file if it exists
if [ -f "$SYNC_EXCLUDE_FILE" ]; then
    BACKUP_FILE="${SYNC_EXCLUDE_FILE}.backup.$(date +%Y%m%d_%H%M%S)"
    echo "Creating backup: $BACKUP_FILE"
    cp "$SYNC_EXCLUDE_FILE" "$BACKUP_FILE"
fi

# Custom ignore patterns to add
CUSTOM_PATTERNS=(
    "# Development dependencies"
    "node_modules/"
    "vendor/"
    "bower_components/"
    ""
    "# Build outputs"
    ".next/"
    "dist/"
    "build/"
    "out/"
    "target/"
    "*.egg-info/"
    "__pycache__/"
    ""
    "# IDE/Editor files"
    ".vscode/"
    ".idea/"
    "*.swp"
    "*.swo"
    "*~"
    ""
    "# OS files"
    ".DS_Store"
    "Thumbs.db"
    "desktop.ini"
    ""
    "# Version control"
    ".git/"
    ".svn/"
    ".hg/"
    ""
    "# Cache directories"
    ".cache/"
    "cache/"
    "*.cache/"
    ".pytest_cache/"
    ".mypy_cache/"
    ""
    "# Log files"
    "*.log"
    "logs/"
    ""
    "# Environment files (often contain secrets)"
    ".env.local"
    ".env.*.local"
    ""
    "# Temporary files"
    "tmp/"
    "temp/"
    "*.tmp"
)

# Function to check if a pattern already exists in the file
pattern_exists() {
    local pattern="$1"
    local file="$2"
    
    # Skip comment lines and empty lines for existence check
    if [[ "$pattern" == \#* ]] || [[ -z "$pattern" ]]; then
        return 1
    fi
    
    if [ -f "$file" ]; then
        grep -Fxq "$pattern" "$file" 2>/dev/null
        return $?
    fi
    return 1
}

echo "Updating Nextcloud ignore patterns..."
echo "Config file: $SYNC_EXCLUDE_FILE"
echo ""

# Add custom patterns if they don't exist
ADDED_COUNT=0
for pattern in "${CUSTOM_PATTERNS[@]}"; do
    if ! pattern_exists "$pattern" "$SYNC_EXCLUDE_FILE"; then
        echo "$pattern" >> "$SYNC_EXCLUDE_FILE"
        if [[ "$pattern" != \#* ]] && [[ -n "$pattern" ]]; then
            echo "Added: $pattern"
            ((ADDED_COUNT++))
        fi
    fi
done

echo ""
echo "Done! Added $ADDED_COUNT new patterns."
echo ""
echo "NOTE: You may need to restart the Nextcloud client for changes to take effect."
echo "On Linux: You can restart it from the system tray"
echo "On macOS: Right-click Nextcloud in menu bar → Quit, then reopen"
