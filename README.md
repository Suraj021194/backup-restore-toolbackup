# Backup & Restore Tool

A Bash script that creates timestamped tar.gz backups of a directory, and restores them later to a chosen location.

## Features
- Backs up any directory into a compressed, timestamped archive
- Preserves clean relative paths inside the archive (no absolute path clutter)
- Restores a previously created archive to any destination
- Validates required arguments before running

## Usage

**Backup:**
```bash
./backup_tool.sh --source /path/to/data --dest /path/to/backups
```

**Restore:**
```bash
./backup_tool.sh --restore /path/to/backups/backup_TIMESTAMP.tar.gz --restore-to /path/to/restore
```

## Arguments
- `--source` : directory to back up
- `--dest` : where to store the backup archive
- `--restore` : path to a backup archive to restore
- `--restore-to` : where to extract the restored archive