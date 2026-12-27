# DATACOMSAT VerifyNet

**Local network, TLS & file integrity inspector — closed-source freeware (© 2026 M.M — DATACOMSAT. All Rights Reserved.)**

Single standalone static binary for **Windows (x64)** and **Linux (x64 / ARM64)**. Zero external dependencies, zero telemetry, 100% read-only & defensive.

---

## What's New in v0.2.1

- **Non-Admin Windows Antivirus Detection**: multi-tier read-only fallback chain querying `ROOT\SecurityCenter2` (`AntiVirusProduct`, decoding `productState` real-time & definition bits — detects both Windows Defender and third-party AV suites without admin rights), falling back to `sc query WinDefend` + registry, and `Get-MpComputerStatus` enrichment.
- **Calibrated PC Security Posture Score**: distinguishes critical active risks (Firewall OFF, AV OFF, active incoming peers, or non-standard high-risk exposed services) from stock OS default flat-network listeners protected by an active host firewall with 0 incoming peers.
- **Upgraded Network Map & Process Visibility**: displays host OS/arch cleanly on the central `This PC` node, renders process names & PIDs directly on listener and outbound SVG nodes + hover tooltips + inspector panel, distinguishes firewall-protected OS listeners, and adds an instant search/filter bar.
- **New `[6] Settings` Panel & Multilingual UI / CLI (`FR` / `EN` / `العربية`)**:
  - Instant **FR / EN / AR (RTL)** live language switcher in both the PowerShell/CLI interactive menu (`[9]` + `--lang fr|en|ar`) and the web UI header & Settings tab.
  - **Privacy / Demo Mask Mode**: 1-click masking of hostname (`WORKSTATION-01`), IPs (RFC 5737), MAC addresses, and local paths in the UI and exported JSON diagnostics.
  - **Live Refresh & Step Progress Indicator**: pulsing Live/Paused/Disconnected status pill, step-by-step elapsed progress bar, in-flight & abort guards, `1s`/`2s`/`5s` polling selector, `R` refresh shortcut, and token-protected `Stop` (`POST /api/shutdown`) button.
  - **One-Click Copy SHA-256 / SHA-512** buttons in File Integrity and **Sanitized Diagnostic JSON Export**.
  - **Safe Demo Mode (`verifynet ui --demo-safe`)**: serves 100% synthetic RFC 5737 demonstration data with zero real host details ever read or exposed.
  - **Official CVE & Security Advisories Reference Card**: 10 verified static institutional & vendor links (zero background network calls).

---

## Downloads — v0.2.1

All release binaries are located in [`releases/v0.2.1/`](releases/v0.2.1/) with verified checksums in [`releases/v0.2.1/SHA256SUMS.txt`](releases/v0.2.1/SHA256SUMS.txt):

| Platform | File | Notes |
|---|---|---|
| Windows x64 | `verifynet-v0.2.1-windows-amd64.exe` | Double-click opens interactive menu (`[1]` launches Visual Dashboard, `[9]` switches FR/EN/AR) |
| Linux x64 | `verifynet-v0.2.1-linux-amd64` | Static binary (`CGO_ENABLED=0`) |
| Linux ARM64 | `verifynet-v0.2.1-linux-arm64` | Static binary (`CGO_ENABLED=0`) |
| Debian / Ubuntu x64 | `verifynet_0.2.1_amd64.deb` | Includes `/usr/bin/verifynet`, icon & `.desktop` launcher |
| Debian / Ubuntu ARM64 | `verifynet_0.2.1_arm64.deb` | Includes `/usr/bin/verifynet`, icon & `.desktop` launcher |

Verify checksums after downloading:

```bash
sha256sum -c SHA256SUMS.txt
```

---

## Quick Start

```bash
# Launch the local offline visual dashboard in your browser (127.0.0.1 only)
verifynet ui

# Launch directly in French, English, or Arabic
verifynet ui --lang fr
verifynet ui --lang ar

# Launch in 100% synthetic RFC 5737 demonstration mode (zero real host data)
verifynet ui --demo-safe

# Real-time PC security posture vs OS / Antivirus
verifynet net posture

# Flat-network, exposed ports & passive ARP neighbor audit
verifynet net audit

# Live network throughput (RX / TX)
verifynet net traffic --duration 10s

# Watch for new listening ports & incoming/outbound connections with JSONL logging
verifynet net watch --interval 2s --duration 30s --log events.jsonl

# Inspect TLS certificate, cipher strength & TLS 1.0/1.1 rejection
verifynet net tls example.com

# File integrity: hash, verify manifest, or bit-for-bit folder diff
verifynet hash -r ./downloads -o SHA256SUMS.txt
verifynet verify SHA256SUMS.txt --root ./downloads
verifynet diff ./backup-a ./backup-b --algo sha512
```

---

## Official CVE & Security Advisories (Static Reference)

VerifyNet never performs background network calls; these official portals are provided as static references for checking OS and software patches:

- **CERT-FR (ANSSI)**: https://www.cert.ssi.gouv.fr/
- **Cybermalveillance.gouv.fr**: https://www.cybermalveillance.gouv.fr/
- **CVE Program**: https://www.cve.org/
- **NIST NVD**: https://nvd.nist.gov/
- **CISA KEV (Known Exploited Vulnerabilities)**: https://www.cisa.gov/known-exploited-vulnerabilities-catalog
- **Microsoft MSRC Update Guide**: https://msrc.microsoft.com/update-guide
- **Apple Security Releases**: https://support.apple.com/en-us/100100
- **Android Security Bulletins**: https://source.android.com/docs/security/bulletin
- **Ubuntu Security Notices**: https://ubuntu.com/security/notices
- **Debian Security Advisories**: https://www.debian.org/security/

---

## Security & Privacy Guarantees

- **100% Read-Only & Defensive**: never scans other hosts, never injects packets, never modifies firewall, antivirus, or OS settings.
- **Zero Telemetry**: makes no outbound calls unless you explicitly run `net tls` or `net dns` against a target host.
- **Loopback-Only UI**: `verifynet ui` binds strictly to `127.0.0.1`, enforces strict `Content-Security-Policy`, and requires a per-session random token for all `/api/*` requests.
- **Closed-Source Freeware**: free to use and redistribute unmodified with `LICENSE`; source code is proprietary (`© 2026 M.M — DATACOMSAT. All Rights Reserved.`). See [`LICENSE`](LICENSE) and [`SECURITY.md`](SECURITY.md).
