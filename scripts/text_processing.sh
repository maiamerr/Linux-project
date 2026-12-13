#!/bin/bash

set -e

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

DEMO_DIR="$PROJECT_DIR/text_processing_demo"
REPORT_DIR="$PROJECT_DIR/reports"

mkdir -p "$DEMO_DIR" "$REPORT_DIR"

DATA_FILE="$DEMO_DIR/sample.log"
REPORT_FILE="$REPORT_DIR/text_processing_report.txt"

# Create sample data
cat > "$DATA_FILE" <<'EOF'
INFO Application started
ERROR Disk space low
INFO User logged in
WARNING High memory usage
ERROR Disk space low
INFO Backup completed
WARNING High memory usage
ERROR Network timeout
EOF

echo "========== TEXT PROCESSING =========="

{
    echo "1. First three lines:"
    head -n 3 "$DATA_FILE"

    echo ""
    echo "2. Last three lines:"
    tail -n 3 "$DATA_FILE"

    echo ""
    echo "3. Search for ERROR:"
    grep -n "ERROR" "$DATA_FILE"

    echo ""
    echo "4. Count ERROR lines:"
    grep -c "ERROR" "$DATA_FILE"

    echo ""
    echo "5. Sort and count repeated lines:"
    sort "$DATA_FILE" | uniq -c

    echo ""
    echo "6. Count lines, words and bytes:"
    wc -l -w -c "$DATA_FILE"

    echo ""
    echo "7. Find all TXT files:"
    find "$PROJECT_DIR" -type f -name "*.txt" | sort

    echo ""
    echo "8. Count TXT files:"
    find "$PROJECT_DIR" -type f -name "*.txt" | wc -l

} | tee "$REPORT_FILE"

echo ""
echo "Text processing completed successfully!"
echo "Report saved in: $REPORT_FILE"
