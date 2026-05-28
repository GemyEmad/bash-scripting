#!/usr/bin/env bash

set -euo pipefail

today=$(date +"%Y-%m-%d")
timestamp=$(date +"%H-%M-%S")

backup_dir="/var/backups/backup-$today"
source_file="/var/log/syslog"

# Create backup directory if needed
if [[ ! -d "$backup_dir" ]]; then
    echo "Creating directory: $backup_dir"
    mkdir -p "$backup_dir"
fi

# Validate source file
if [[ ! -f "$source_file" || ! -r "$source_file" ]]; then
    echo "Error: Source file does not exist or is not readable."
    exit 1
fi

# Warn if empty
if [[ ! -s "$source_file" ]]; then
    echo "Warning: Source file is empty."
fi

backup_file="$backup_dir/syslog-$timestamp.bak"

# Copy file
if cp "$source_file" "$backup_file"; then
    echo "Backup completed successfully:"
    echo "$backup_file"
else
    echo "Backup failed."
    exit 1
fi