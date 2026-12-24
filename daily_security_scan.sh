#!/bin/bash
# Security Scan Agent Script
WORKSPACE="/srv/user/andreas/.openclaw/workspace/security-agent"
LOGFILE="$WORKSPACE/scan_results.log"
SUMMARYFILE="$WORKSPACE/scan_summary.txt"

echo "--- Security Scan started at $(date) ---" > "$LOGFILE"

# Run Lynis audit in non-interactive mode
lynis audit system --quick >> "$LOGFILE" 2>&1

echo "--- Scan completed at $(date) ---" >> "$LOGFILE"

# Extract Warnings and Suggestions for the summary
echo "SECURITY SCAN SUMMARY - $(date)" > "$SUMMARYFILE"
echo "==========================================" >> "$SUMMARYFILE"
echo "" >> "$SUMMARYFILE"
echo "[!] WARNINGS:" >> "$SUMMARYFILE"
grep "Warning:" "$LOGFILE" >> "$SUMMARYFILE" || echo "No critical warnings found." >> "$SUMMARYFILE"
echo "" >> "$SUMMARYFILE"
echo "[i] SUGGESTIONS:" >> "$SUMMARYFILE"
grep "Suggestion:" "$LOGFILE" >> "$SUMMARYFILE" || echo "No suggestions found." >> "$SUMMARYFILE"
echo "" >> "$SUMMARYFILE"
echo "==========================================" >> "$SUMMARYFILE"
echo "Full log available at: $LOGFILE" >> "$SUMMARYFILE"

# Send summary via email
mail -s "Daily Security Scan Report - $(date '+%F')" mail@andreasluther.de < "$SUMMARYFILE"
