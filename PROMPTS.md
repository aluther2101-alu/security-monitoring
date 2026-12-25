# Agent Analysis Prompts
These prompts are used by the OpenClaw Agent to analyze the output of the security and network monitoring scripts.

## 1. Daily Security Scan Prompt
**Goal:** Evaluate system hardening and identify critical vulnerabilities.

**Prompt:**
> 1. Run the security scan script: `sudo /srv/user/andreas/.openclaw/workspace/security-agent/daily_security_scan.sh`.
> 2. Read the `scan_summary.txt` file.
> 3. Analyze the `WARNINGS` and `SUGGESTIONS` from Lynis.
> 4. Carefully examine the `UPGRADABLE PACKAGES` section. Cross-reference these packages with current CVE databases to identify if any of the updates fix critical security vulnerabilities.
> 5. Send a report to `mail@andreasluther.de` and post it here in the chat in GERMAN. The report should include:
>    - Overall security status.
>    - Specific critical CVEs found in upgradable packages.
>    - Recommendations for patching.
>    - The full content of `scan_summary.txt`.

---

## 2. Hourly Network Monitor Prompt
**Goal:** Detect anomalies, suspicious ports, or large data transfers.

**Prompt:**
> 1. Führe das Netzwerk-Monitor-Skript aus: `sudo /srv/user/andreas/.openclaw/workspace/network-monitor/hourly_network_scan.sh`.
> 2. Lies die Datei `network_summary.txt` aus.
> 3. Werte den Traffic auf Anomalien, große Transfers, verdächtige Muster und insbesondere auf ungewöhnliche genutzte TCP/UDP-Ports aus.
> 4. Sende eine E-Mail an `mail@andreasluther.de` in DEUTSCHER Sprache. Die Mail soll eine analytische Bewertung (Status, Fazit, auffällige Ports) und den vollständigen Inhalt von `network_summary.txt` enthalten.
> 5. Poste dieselbe Bewertung und Zusammenfassung ebenfalls in deutscher Sprache hier im Chat.
