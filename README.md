# DATACOMSAT VerifyNet

**Local network, TLS & file integrity inspector — closed-source freeware (© 2026 M.M — DATACOMSAT. All Rights Reserved.)**

Single standalone static binary for **Windows (x64)** and **Linux (x64 / ARM64)**. Zero external dependencies, zero telemetry, 100% read-only & defensive.

---

## What's New in v0.2.0

- **Embedded Offline Visual Dashboard (`verifynet ui`)**: 100% local dark-mode web UI bound strictly to `127.0.0.1` with per-session token protection and strict CSP — no internet or external assets required:
  1. **Real-Time PC Security Posture ("Second-Opinion vs Antivirus")**: side-by-side comparison of OS/Antivirus controls (Windows Defender, Firewall profiles, UAC, SmartScreen; Linux ufw/firewalld/AppArmor/ASLR/SYN cookies) vs VerifyNet independent live network findings (`ALIGNED` / `GAPS DETECTED` / `ATTENTION`).
  2. **Live Network Traffic**: Task-Manager-style 1-second RX/TX throughput chart, peak rates, and session counters.
  3. **Interactive Network Map & Connections**: SVG topology of `This PC`, passive local ARP neighbors, listening services with process names, and grouped outbound endpoints, plus a filterable table.
  4. **TLS & Handshake Inspector**: inspect any `host:port`, check deprecated **TLS 1.0 / TLS 1.1** acceptance, cipher suite strength rating (`STRONG`/`MODERATE`/`WEAK`), SNI, certificate chain, and validity bar.
  5. **File Integrity & Folder Diff**: compute SHA-256 / SHA-512 hashes or compare two directories bit-for-bit with JSON export.
- **Flat-Network & Passive ARP Audit (`net audit`)**: detects exposed LLMNR (`5355`), NetBIOS (`137/138/139`), mDNS (`5353`), SSDP (`1900`), SMB (`445`), RDP (`3389`), and printer/web admin interfaces (`80/631/9100`), reads the passive local ARP cache (zero active scanning), resolves process names next to PIDs, and groups duplicate outbound connections.
- **Real-Time PC Security Posture CLI (`net posture [--json]`)**: full side-by-side OS/AV vs VerifyNet comparator in the terminal.
- **Upgraded `net watch`**: process names next to PIDs, red `[ALERT]` reserved for real incoming connections or new listening ports, cyan `[NEW]` for outbound connections, and `--log <file>` export (JSONL or plain timestamped text).
- **Upgraded `net tls`**: deprecated TLS 1.0 & TLS 1.1 acceptance probe, cipher suite strength rating, and concise handshake notes.
- **Custom VerifyNet Icon & Windows PE Metadata**: embedded multi-resolution `.ico` and `VERSIONINFO` copyright metadata on Windows, plus `.desktop` launcher and 256×256 icon in the Linux `.deb` packages.

---

## Downloads — v0.2.0

All release binaries are located in [`releases/v0.2.0/`](releases/v0.2.0/) with verified checksums in [`releases/v0.2.0/SHA256SUMS.txt`](releases/v0.2.0/SHA256SUMS.txt):

| Platform | File | Notes |
|---|---|---|
| Windows x64 | `verifynet-v0.2.0-windows-amd64.exe` | Double-click opens interactive menu (`[1]` launches Visual Dashboard) |
| Linux x64 | `verifynet-v0.2.0-linux-amd64` | Static binary (`CGO_ENABLED=0`) |
| Linux ARM64 | `verifynet-v0.2.0-linux-arm64` | Static binary (`CGO_ENABLED=0`) |
| Debian / Ubuntu x64 | `verifynet_0.2.0_amd64.deb` | Includes `/usr/bin/verifynet`, manpage, icon & `.desktop` |
| Debian / Ubuntu ARM64 | `verifynet_0.2.0_arm64.deb` | Includes `/usr/bin/verifynet`, manpage, icon & `.desktop` |

Verify checksums after downloading:

```bash
sha256sum -c SHA256SUMS.txt
```

---

## Quick Start

```bash
# Launch the local offline visual dashboard in your browser (127.0.0.1 only)
verifynet ui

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

## Security & Privacy Guarantees

- **100% Read-Only & Defensive**: never scans other hosts, never injects packets, never modifies firewall, antivirus, or OS settings.
- **Zero Telemetry**: makes no outbound calls unless you explicitly run `net tls` or `net dns` against a target host.
- **Loopback-Only UI**: `verifynet ui` binds strictly to `127.0.0.1`, enforces strict `Content-Security-Policy`, and requires a per-session random token for all `/api/*` requests.
- **Closed-Source Freeware**: free to use and redistribute unmodified with `LICENSE`; source code is proprietary (`© 2026 M.M — DATACOMSAT. All Rights Reserved.`). See [`LICENSE`](LICENSE) and [`SECURITY.md`](SECURITY.md).
