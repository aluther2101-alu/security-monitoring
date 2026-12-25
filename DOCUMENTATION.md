# System Security & Network Monitoring Documentation
**Version:** 1.1.0
**Date:** 2026-12-26

## Overview
This system provides automated daily security audits and hourly network traffic analysis for a Linux server (OpenMediaVault). It identifies system vulnerabilities and monitors for unusual network activity, reporting results via both a local chat agent and email.

---

## 1. Daily Security Scan
### Purpose
To perform a non-destructive security audit of the system configuration and software.

### Components
- **Tool:** `lynis` (Open Source security auditing tool).
- **Script:** `daily_security_scan.sh`
- **Frequency:** Daily at 04:00 CET.
- **Output:** 
  - `scan_results.log` (Full detailed log).
  - `scan_summary.txt` (Concise report of warnings and suggestions).

### Setup & Requirements
1. **Installation:** `sudo apt-get install lynis`
2. **Permissions:** The script requires root privileges to access system configuration files.
   - **Sudoers entry:** `andreas ALL=(ALL) NOPASSWD: /srv/user/andreas/.openclaw/workspace/security-agent/daily_security_scan.sh`
3. **Automation:** Configured via OpenClaw `automations` (Cron: `0 4 * * *`).

---

## 2. Hourly Network Monitor
### Purpose
To detect anomalous network behavior, large data transfers, or unauthorized connections.

### Components
- **Tool:** `tshark` (Command-line version of Wireshark).
- **Script:** `hourly_network_scan.sh`
- **Frequency:** Hourly (on the hour).
- **Process:** Captures traffic for 300 seconds (5 mins) $\rightarrow$ Analyzes Top IPs $\rightarrow$ Analyzes Protocol distribution.
- **Output:** 
  - `capture.pcap` (Raw packet capture).
  - `network_analysis.log` (Execution log).
  - `network_summary.txt` (Summary of traffic patterns).

### Setup & Requirements
1. **Installation:** `sudo apt-get install tshark`
2. **Permissions:** Root access is required to put the network interface in promiscuous mode.
   - **Sudoers entry:** `andreas ALL=(ALL) NOPASSWD: /srv/user/andreas/.openclaw/workspace/network-monitor/hourly_network_scan.sh`
3. **Automation:** Configured via OpenClaw `automations` (Cron: `0 * * * *`).

---

## 3. Reporting & Notification
Reports are delivered via two channels:
1. **Local Agent:** Summaries are posted directly to the OpenClaw chat.
2. **Email:** Reports are sent via the system's configured SMTP relay (OpenMediaVault/Postfix).
   - **Recipients:** `mail@andreasluther.de`
   - **Tools used:** `mail` binary.

---

## 4. Maintenance
- **Updating Scripts:** Edits should be made to the scripts in the `/srv/user/andreas/.openclaw/workspace/` directories.
- **Log Rotation:** Note that `capture.pcap` is overwritten every hour to save disk space.
- **Version Control:** All scripts and this documentation are versioned and stored on GitHub.
