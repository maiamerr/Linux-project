#!/bin/bash

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
REPORT_DIR="$PROJECT_DIR/reports"

mkdir -p "$REPORT_DIR"

REPORT_FILE="$REPORT_DIR/system_info_report.txt"

cd "$PROJECT_DIR"

{
    echo "========== SYSTEM INFORMATION REPORT =========="
    echo ""

    echo "1. Current User:"
    whoami

    echo ""
    echo "2. Current Date and Time:"
    date

    echo ""
    echo "3. Hostname:"
    hostname

    echo ""
    echo "4. Current Directory:"
    pwd

    echo ""
    echo "5. Disk Usage:"
    df -h "$PROJECT_DIR"

    echo ""
    echo "6. Memory Information:"
    free -h

    echo ""
    echo "7. Running Processes:"
    ps -u "$(whoami)" -o pid,comm,%cpu,%mem --sort=-%cpu | head -n 6

    echo ""
    echo "========== REPORT COMPLETED =========="

} | tee "$REPORT_FILE"

echo ""
echo "Report saved successfully!"
echo "Report location: $REPORT_FILE"

