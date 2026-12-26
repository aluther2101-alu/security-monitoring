# System-Sicherheits- & Netzwerk-Überwachung Dokumentation
**Version:** 1.1.0
**Datum:** 26.12.2026

## Übersicht
Dieses System bietet automatisierte tägliche Sicherheitsaudits und eine stündliche Analyse des Netzwerkverkehrs für einen Linux-Server (OpenMediaVault). Es identifiziert Systemschwachstellen und überwacht den Netzwerkverkehr auf ungewöhnliche Aktivitäten. Die Ergebnisse werden sowohl über einen lokalen Chat-Agenten als auch per E-Mail gemeldet.

---

## 1. Täglicher Sicherheits-Scan
### Zweck
Durchführung eines nicht-destruktiven Sicherheits-Audits der Systemkonfiguration und der installierten Software.

### Komponenten
- **Tool:** `lynis` (Open-Source-Tool für Sicherheits-Audits).
- **Skript:** `daily_security_scan.sh`
- **Intervall:** Täglich um 04:00 Uhr MEZ.
- **Ausgabe:** 
  - `scan_results.log` (Vollständiges detailliertes Protokoll).
  - `scan_summary.txt` (Kompakter Bericht über Warnungen und Vorschläge).

### Einrichtung & Anforderungen
1. **Installation:** `sudo apt-get install lynis`
2. **Berechtigungen:** Das Skript benötigt Root-Rechte, um Systemkonfigurationsdateien lesen zu können.
   - **Sudoers-Eintrag:** `andreas ALL=(ALL) NOPASSWD: /srv/user/andreas/.openclaw/workspace/security-agent/daily_security_scan.sh`
3. **Automatisierung:** Konfiguriert über OpenClaw `automations` (Cron: `0 4 * * *`).

---

## 2. Stündlicher Netzwerk-Monitor
### Zweck
Erkennung von anomalem Netzwerkverhalten, großen Datentransfers oder unbefugten Verbindungen.

### Komponenten
- **Tool:** `tshark` (Kommandozeilen-Version von Wireshark).
- **Skript:** `hourly_network_scan.sh`
- **Intervall:** Stündlich (zur vollen Stunde).
- **Prozess:** Erfassung des Verkehrs für 300 Sekunden (5 Min) $\rightarrow$ Analyse der Top-IPs $\rightarrow$ Analyse der Protokollverteilung und Ports.
- **Ausgabe:** 
  - `capture.pcap` (Rohdaten der Paketaufnahme).
  - `network_analysis.log` (Ausführungs-Protokoll).
  - `network_summary.txt` (Zusammenfassung der Verkehrsmuster).

### Einrichtung & Anforderungen
1. **Installation:** `sudo apt-get install tshark`
2. **Berechtigungen:** Root-Zugriff ist erforderlich, um die Netzwerkschnittstelle in den Promiscuous-Modus zu versetzen.
   - **Sudoers-Eintrag:** `andreas ALL=(ALL) NOPASSWD: /srv/user/andreas/.openclaw/workspace/network-monitor/hourly_network_scan.sh`
3. **Automatisierung:** Konfiguriert über OpenClaw `automations` (Cron: `0 * * * *`).

---

## 3. Berichterstattung & Benachrichtigung
Die Berichte werden über zwei Kanäle zugestellt:
1. **Lokaler Agent:** Zusammenfassungen werden direkt im OpenClaw-Chat gepostet.
2. **E-Mail:** Berichte werden über das konfigurierte SMTP-Relay des Systems (OpenMediaVault/Postfix) versendet.
   - **Empfänger:** `mail@andreasluther.de`
   - **Verwendete Tools:** `mail`-Binary.

---

## 4. Wartung
- **Aktualisierung der Skripte:** Änderungen sollten in den Skripten unter `/srv/user/andreas/.openclaw/workspace/` vorgenommen werden.
- **Log-Rotation:** Beachten Sie, dass `capture.pcap` jede Stunde überschrieben wird, um Speicherplatz zu sparen.
- **Versionsverwaltung:** Alle Skripte und diese Dokumentation sind versioniert und auf GitHub gespeichert.
