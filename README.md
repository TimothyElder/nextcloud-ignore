# Nextcloud Ignore Patterns Updater

This script updates your Nextcloud sync-exclude.lst file with common development patterns that should not be synced.

## Usage

### On macOS or Linux:

```bash
# Make the script executable (if not already)
chmod +x update-nextcloud-ignores.sh

# Run the script
./update-nextcloud-ignores.sh
```

## What It Does

1. Detects your operating system (macOS or Linux)
2. Locates your Nextcloud config directory
3. Creates a backup of your existing sync-exclude.lst file
4. Adds missing ignore patterns without duplicating existing ones
5. Reports how many patterns were added

## Patterns Added

The script adds ignore patterns for:
- **Dependencies**: node_modules, vendor, bower_components
- **Build outputs**: .next, dist, build, out, etc.
- **IDE files**: .vscode, .idea, .swp files
- **OS files**: .DS_Store, Thumbs.db, desktop.ini
- **Version control**: .git, .svn, .hg
- **Cache directories**: .cache, various language-specific caches
- **Log files**: *.log, logs/
- **Environment files**: .env.local (which may contain secrets)
- **Temporary files**: tmp, temp, *.tmp

## After Running

**Restart your Nextcloud client** for changes to take effect:

- **macOS**: Right-click Nextcloud in menu bar → Quit, then reopen
- **Linux**: Quit from system tray, then restart

## Backup

The script automatically creates a timestamped backup of your original file:
```
sync-exclude.lst.backup.YYYYMMDD_HHMMSS
```

## File Locations

- **macOS**: `~/Library/Application Support/Nextcloud/sync-exclude.lst`
- **Linux**: `~/.config/Nextcloud/sync-exclude.lst`

## Deploying to Multiple Machines

You can copy this script to your Nextcloud folder and run it on each machine, or keep it in version control for your development setup.

## Customization

Edit the `CUSTOM_PATTERNS` array in the script to add or remove patterns based on your needs.
