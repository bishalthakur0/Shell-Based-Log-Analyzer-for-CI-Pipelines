#!/bin/bash

# Source the configuration file for regex patterns
source ./config.sh

LOG_FILE="$1"
REPORT_DIR="reports"

if [ -z "$LOG_FILE" ]; then
    echo "Usage: $0 <log_file>"
    exit 1
fi

if [ ! -f "$LOG_FILE" ]; then
    echo "Error: Log file '$LOG_FILE' not found."
    exit 1
fi

mkdir -p "$REPORT_DIR"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
REPORT_FILE="$REPORT_DIR/analysis_report_${TIMESTAMP}.txt"

echo "Log Analysis Report - ${TIMESTAMP}" > "$REPORT_FILE"
echo "------------------------------------" >> "$REPORT_FILE"
echo "Analyzing log file: ${LOG_FILE}" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "### 1. Error Categorization ###" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "#### Application Errors ####" >> "$REPORT_FILE"
grep -E -i "$APP_ERROR_PATTERNS" "$LOG_FILE" | sed 's/^/  - /' >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "#### UI/DOM Failures (Selenium) ####" >> "$REPORT_FILE"
grep -E -i "$UI_ERROR_PATTERNS" "$LOG_FILE" | sed 's/^/  - /' >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "#### Infrastructure/Network Problems ####" >> "$REPORT_FILE"
grep -E -i "$INFRA_ERROR_PATTERNS" "$LOG_FILE" | sed 's/^/  - /' >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "#### Flaky Test Indicators ####" >> "$REPORT_FILE"
grep -E -i "$FLAKY_TEST_PATTERNS" "$LOG_FILE" | sed 's/^/  - /' >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "### 2. Stack Traces and Key Failure Points ###" >> "$REPORT_FILE"
# This is a basic example. More sophisticated stack trace extraction might be needed.
# For Java stack traces, often lines start with 'at ' or similar.
# This will capture lines that look like stack traces and some context around them.
awk '/Exception|Error/{p=1;print;next} p && /\tat /{print} /^[[:space:]]*$/{p=0}' "$LOG_FILE" | sed 's/^/  - /' >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "### 3. Summary of Common Error Signatures (Top 5) ###" >> "$REPORT_FILE"
grep -E -o "($APP_ERROR_PATTERNS|$UI_ERROR_PATTERNS|$INFRA_ERROR_PATTERNS)" "$LOG_FILE" \
    | sort | uniq -c | sort -nr | head -n 5 | sed 's/^/  - /' >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "Analysis complete. Report saved to: ${REPORT_FILE}"
cat "$REPORT_FILE"