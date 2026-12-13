#!/bin/bash

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BACKUP_DIR="$PROJECT_DIR/backup"
RESTORE_DIR="$PROJECT_DIR/restore_test"

create_backup() {
    SOURCE_REL="${1:-file_demo}"

    if [[ "$SOURCE_REL" = /* || "$SOURCE_REL" == -* ]] ||
       [[ "/$SOURCE_REL/" == *"/../"* ]]; then
        echo "Error: Invalid source path."
        return 1
    fi

    SOURCE_DIR="$PROJECT_DIR/$SOURCE_REL"

    if [ ! -d "$SOURCE_DIR" ]; then
        echo "Error: Source directory does not exist!"
        return 1
    fi

    mkdir -p "$BACKUP_DIR"

    DATE=$(date +"%Y-%m-%d_%H-%M-%S")
    BACKUP_FILE="$BACKUP_DIR/linux_project_$DATE.tar.gz"

    if tar -czf "$BACKUP_FILE" \
        -C "$PROJECT_DIR" "$SOURCE_REL"; then

        echo "Backup created successfully!"
        echo "Backup file: $BACKUP_FILE"
    else
        echo "Backup failed!"
        return 1
    fi
}

restore_file() {
    ARCHIVE="$1"
    TARGET="$2"

    if [ ! -f "$ARCHIVE" ]; then
        echo "Error: Backup file not found!"
        return 1
    fi

    if [[ "$TARGET" = /* || "$TARGET" == -* ]] ||
       [[ "/$TARGET/" == *"/../"* ]]; then
        echo "Error: Invalid file path!"
        return 1
    fi

    if ! tar -tzf "$ARCHIVE" | grep -Fxq -- "$TARGET"; then
        echo "Error: File not found inside backup!"
        return 1
    fi

    mkdir -p "$RESTORE_DIR"

    if tar -xzf "$ARCHIVE" -C "$RESTORE_DIR" "$TARGET"; then
        echo "File restored successfully!"
        echo "Restored location: $RESTORE_DIR/$TARGET"
    else
        echo "Restore failed!"
        return 1
    fi
}

case "${1:-backup}" in
    backup)
        create_backup "${2:-file_demo}"
        ;;
    restore)
        if [ "$#" -ne 3 ]; then
            echo "Usage: bash backup.sh restore ARCHIVE FILE"
            exit 1
        fi
        restore_file "$2" "$3"
        ;;
    *)
        echo "Invalid option."
        echo "Use: backup or restore"
        exit 1
        ;;
esac
