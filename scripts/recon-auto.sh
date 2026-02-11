#!/bin/bash

# ===============================
# Recon Automation Script
# Author : Siswadi
# ===============================

INPUT_FILE="input/domains.txt"
OUTPUT_DIR="output"
LOG_DIR="logs"

ALL_SUBS="$OUTPUT_DIR/all-subdomains.txt"
LIVE_HOSTS="$OUTPUT_DIR/live.txt"

PROGRESS_LOG="$LOG_DIR/progress.log"
ERROR_LOG="$LOG_DIR/errors.log"

# Ensure Go bin in PATH (safety)
export PATH=$PATH:$(go env GOPATH)/bin

# Timestamp function
timestamp() {
    date "+%Y-%m-%d %H:%M:%S"
}

# Create required directories
mkdir -p "$OUTPUT_DIR" "$LOG_DIR"

# Ensure files exist (avoid wc error)
touch "$ALL_SUBS" "$LIVE_HOSTS" "$PROGRESS_LOG" "$ERROR_LOG"

echo "[$(timestamp)] Recon started" | tee -a "$PROGRESS_LOG"

# Check dependencies
for tool in subfinder httpx anew; do
    if ! command -v $tool &>/dev/null; then
        echo "[$(timestamp)] ERROR: $tool not installed" | tee -a "$ERROR_LOG"
        exit 1
    fi
done

# Check input file
if [[ ! -f "$INPUT_FILE" ]]; then
    echo "[$(timestamp)] ERROR: domains.txt not found" | tee -a "$ERROR_LOG"
    exit 1
fi

# Clear old output (optional but clean)
> "$ALL_SUBS"
> "$LIVE_HOSTS"

# Recon process
while read -r domain; do
    [[ -z "$domain" ]] && continue

    echo "[$(timestamp)] Enumerating subdomains for $domain" | tee -a "$PROGRESS_LOG"

    subfinder -silent -d "$domain" -timeout 10 -max-time 2 2>>"$ERROR_LOG" \
        | anew "$ALL_SUBS" >>"$PROGRESS_LOG"

done < "$INPUT_FILE"

# Count unique subdomains
TOTAL_SUBS=$(wc -l < "$ALL_SUBS")
echo "[$(timestamp)] Total unique subdomains: $TOTAL_SUBS" | tee -a "$PROGRESS_LOG"

# Filter live hosts (LIMIT for demo speed)
echo "[$(timestamp)] Checking live hosts with httpx" | tee -a "$PROGRESS_LOG"

head -n 500 "$ALL_SUBS" \
    | httpx -silent -threads 100 -timeout 5 -retries 1 2>>"$ERROR_LOG" \
    | tee "$LIVE_HOSTS" >>"$PROGRESS_LOG"

TOTAL_LIVE=$(wc -l < "$LIVE_HOSTS")

echo "[$(timestamp)] Total live hosts: $TOTAL_LIVE" | tee -a "$PROGRESS_LOG"
echo "[$(timestamp)] Recon finished" | tee -a "$PROGRESS_LOG"
