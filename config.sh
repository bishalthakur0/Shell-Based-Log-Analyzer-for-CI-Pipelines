#!/bin/bash

# Configuration file for Log Analyzer

# Regex patterns for error categorization
# Application errors: Common exceptions in application code
APP_ERROR_PATTERNS="NullPointerException|RuntimeException|Error|Exception in thread"

# UI/DOM failures (Selenium): Errors related to UI interactions or browser issues
UI_ERROR_PATTERNS="NoSuchElementException|TimeoutException|WebDriverException|StaleElementReferenceException|ElementNotInteractableException"

# Infrastructure/network problems: Issues related to environment or connectivity
INFRA_ERROR_PATTERNS="Connection refused|Network unreachable|Host not found|SocketTimeoutException|ConnectException"

# Flaky test indicators: Patterns suggesting inconsistent test behavior
FLAKY_TEST_PATTERNS="retry|inconsistent pass|fail on retry|flaky test|test failed on attempt"

# Add more patterns as needed for specific projects or log types

# Example of how to use these in analyze_logs.sh:
# source ./config.sh
# grep -E -i "$APP_ERROR_PATTERNS" "$LOG_FILE"