#!/bin/bash
# Hourly Network Activity Monitor
WORKSPACE="/srv/user/andreas/.openclaw/workspace/network-monitor"
PCAPFILE="$WORKSPACE/capture.pcap"
LOGFILE="$WORKSPACE/network_analysis.log"
SUMMARYFILE="$WORKSPACE/network_summary.txt"

echo "--- Network Capture started at $(date) ---" > "$LOGFILE"

# Capture traffic on all interfaces for 300 seconds (5 minutes)
# Note: This requires sudo. We use /tmp for the initial capture to avoid permission issues.
TMP_PCAP="/tmp/capture_$(date +%s).pcap"
sudo tshark -i any -a duration:300 -w "$TMP_PCAP" >> "$LOGFILE" 2>&1
sudo mv "$TMP_PCAP" "$PCAPFILE" >> "$LOGFILE" 2>&1

echo "--- Capture completed at $(date) ---" >> "$LOGFILE"

# Analyze the capture
echo "NETWORK ACTIVITY SUMMARY - $(date)" > "$SUMMARYFILE"
echo "==========================================" >> "$SUMMARYFILE"
echo "" >> "$SUMMARYFILE"

echo "[!] Top Conversations (IP):" >> "$SUMMARYFILE"
sudo tshark -r "$PCAPFILE" -q -z conv,ip >> "$SUMMARYFILE" 2>&1

echo "" >> "$SUMMARYFILE"
echo "[i] Protocol Distribution:" >> "$SUMMARYFILE"
sudo tshark -r "$PCAPFILE" -q -z io,phs >> "$SUMMARYFILE" 2>&1

echo "" >> "$SUMMARYFILE"
echo "==========================================" >> "$SUMMARYFILE"
echo "Full capture available at: $PCAPFILE" >> "$SUMMARYFILE"

# Send summary via email
mail -s "Hourly Network Activity Report - $(date '+%F %H:%M')" mail@andreasluther.de < "$SUMMARYFILE"
