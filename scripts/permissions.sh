#!/bin/bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEMO_DIR="$PROJECT_DIR/permissions_demo"
REPORT_DIR="$PROJECT_DIR/reports"

mkdir -p "$DEMO_DIR" "$REPORT_DIR"

TEST_FILE="$DEMO_DIR/test_file.txt"
REPORT_FILE="$REPORT_DIR/permissions_report.txt"

echo "Linux Permissions and User Information"

printf "This is a permissions test file.\n" > "$TEST_FILE"

{
    echo "========== USER INFORMATION =========="

    echo "Current User:"
    whoami

    echo ""
    echo "User ID and Groups:"
    id

    echo ""
    echo "Group Membership:"
    groups

    getent group projectteam || true

    echo ""
    echo "========== FILE PERMISSIONS =========="

    echo "Initial Permissions:"
    stat -c '%A (%a) %n' "$TEST_FILE"

    chmod 640 "$TEST_FILE"

    echo ""
    echo "Updated Permissions:"
    stat -c '%A (%a) %n' "$TEST_FILE"

    echo ""
    echo "========== COMPLETED =========="

} | tee "$REPORT_FILE"

echo "Report saved successfully!"
echo "Location: $REPORT_FILE"
