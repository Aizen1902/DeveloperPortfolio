#!/bin/bash
# ==============================================================================
# Script Name : backup.sh
# Description : Creates a timestamped .tar.gz backup of a target directory and
#               logs every operation to ~/DeveloperPortfolio_Backups/backup.log
# Author      : Yash Sharma
# Roll Number : 2601730495
# University  : K.R. Mangalam University (KRMU)
# Usage       : ./backup.sh <source_folder>
# ==============================================================================

set -u

BACKUP_ROOT="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_ROOT/backup.log"

# 1. Check whether an argument was provided
if [ $# -lt 1 ] || [ -z "${1:-}" ]; then
    echo "Error: No source folder provided."
    echo "Usage: $0 <source_folder>"
    exit 1
fi

SOURCE_RAW="$1"

# 2. Check whether the source folder exists
if [ ! -d "$SOURCE_RAW" ]; then
    echo "Error: Directory '$SOURCE_RAW' does not exist."
    exit 1
fi

# Resolve absolute source path cleanly without trailing slash issues
SOURCE_DIR=$(cd "$SOURCE_RAW" && pwd)
FOLDER_NAME=$(basename "$SOURCE_DIR")
PARENT_DIR=$(dirname "$SOURCE_DIR")

# 3. Ensure backup directory exists
mkdir -p "$BACKUP_ROOT"

# 4. Generate timestamp-based filename
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILENAME="${FOLDER_NAME}_backup_${TIMESTAMP}.tar.gz"
BACKUP_PATH="$BACKUP_ROOT/$BACKUP_FILENAME"

# 5. Create compressed .tar.gz archive
if tar -czf "$BACKUP_PATH" -C "$PARENT_DIR" "$FOLDER_NAME"; then
    BACKUP_SIZE=$(du -h "$BACKUP_PATH" | awk '{print $1}')
    LOG_TIME=$(date +"%Y-%m-%d %H:%M:%S")

    echo "============================================================"
    echo "Backup completed successfully!"
    echo "Source Folder : $SOURCE_DIR"
    echo "Backup File   : $BACKUP_PATH"
    echo "File Size     : $BACKUP_SIZE"
    echo "Log File      : $LOG_FILE"
    echo "============================================================"

    # 6. Append record to backup.log
    echo "[$LOG_TIME] SUCCESS | Source: $SOURCE_DIR | Archive: $BACKUP_FILENAME | Size: $BACKUP_SIZE" >> "$LOG_FILE"
else
    LOG_TIME=$(date +"%Y-%m-%d %H:%M:%S")
    echo "Error: Backup failed for '$SOURCE_DIR'."
    echo "[$LOG_TIME] FAILED  | Source: $SOURCE_DIR" >> "$LOG_FILE"
    exit 1
fi
