#!/bin/bash

set -e

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEMO_DIR="$PROJECT_DIR/file_management_demo"

INPUT_DIR="$DEMO_DIR/input"
COPY_DIR="$DEMO_DIR/copies"
ARCHIVE_DIR="$DEMO_DIR/archive"
TEMP_DIR="$DEMO_DIR/temp"

RUN_ID="$(date +%Y%m%d_%H%M%S)_$$"

echo "========== FILE MANAGEMENT =========="

# Create directories using absolute paths
mkdir -p "$INPUT_DIR" "$COPY_DIR" "$ARCHIVE_DIR" "$TEMP_DIR"

echo "Project directories created successfully."

# Create sample files
cd "$DEMO_DIR"

printf "Original sample file.\n" > "input/sample_$RUN_ID.txt"
printf "File to be moved.\n" > "input/move_$RUN_ID.txt"
printf "File to be renamed.\n" > "input/rename_$RUN_ID.txt"
printf "Temporary test file.\n" > "temp/delete_$RUN_ID.txt"

# Copy a file using relative paths
cp "input/sample_$RUN_ID.txt" "copies/sample_copy_$RUN_ID.txt"
echo "File copied successfully."

# Move a file
mv "input/move_$RUN_ID.txt" "archive/moved_$RUN_ID.txt"
echo "File moved successfully."

# Rename a file
mv "input/rename_$RUN_ID.txt" "input/renamed_$RUN_ID.txt"
echo "File renamed successfully."

# Display directory structure
echo "Project directory structure:"
find . -maxdepth 2 -print | sort

# Remove the designated test file only
if [ -f "temp/delete_$RUN_ID.txt" ]; then
    rm -- "temp/delete_$RUN_ID.txt"
    echo "Test file removed successfully."
fi

echo "====================================="
echo "File management completed!"
