#!/bin/bash

set -u

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Display help when requested
if [[ "${1:-}" == "--help" ]]; then
    echo "Usage: bash scripts/menu.sh [--help]"
    exit 0
elif [[ $# -gt 0 ]]; then
    echo "Invalid argument. Use --help."
    exit 2
fi

# Function to run tasks and check errors
run_task() {
    local task_name="$1"
    shift

    echo ""
    echo "Running: $task_name"

    if "$@"; then
        echo "$task_name completed successfully!"
        return 0
    else
        local status=$?
        echo "ERROR: $task_name failed (status: $status)." >&2
        return "$status"
    fi
}

# Function to display system information
show_system_info() {
    run_task "System Information" \
        bash "$PROJECT_DIR/scripts/system_info.sh"
}

# Function to list project files
list_project_files() {
    run_task "List Project Files" \
        find "$PROJECT_DIR" -maxdepth 3 -type f \
        -not -path "$PROJECT_DIR/backup/*" \
        -not -path "$PROJECT_DIR/.git/*" -print
}

# Function to create backup
create_backup() {
    run_task "Create Backup" \
        bash "$PROJECT_DIR/scripts/backup.sh" backup file_demo
}

# Function to display disk usage
show_disk_usage() {
    run_task "Project Disk Usage" du -sh "$PROJECT_DIR"
}

# Main menu loop
while true
do
    echo ""
    echo "========== LINUX PROJECT MENU =========="
    echo "1. Display System Information"
    echo "2. List Project Files"
    echo "3. Create Backup"
    echo "4. Show Project Disk Usage"
    echo "5. Exit"
    echo "========================================"

    if ! read -r -p "Enter your choice: " choice; then
        echo "Input closed. Exiting..."
        break
    fi

    case "$choice" in
        1)
            show_system_info
            ;;
        2)
            list_project_files
            ;;
        3)
            create_backup
            ;;
        4)
            show_disk_usage
            ;;
        5)
            echo "Goodbye!"
            break
            ;;
        *)
            echo "Invalid choice! Please select a number from 1 to 5."
            ;;
    esac

    echo ""
    if ! read -r -p "Press Enter to return to the menu..." pause; then
        echo "Input closed. Exiting..."
        break
    fi
done
