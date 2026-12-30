# DATACOMSAT VerifyNet

**Local network, TLS & file integrity inspector — closed-source freeware (© 2026 M.M — DATACOMSAT. All Rights Reserved.)**

Single standalone static binary for **Windows (x64)** and **Linux (x64 / ARM64)**. Zero external dependencies, zero telemetry, read-only & defensive. It runs locally and connects to the network only when the user starts a TLS or DNS check; it sends nothing to DATACOMSAT.

Published by **DATACOMSAT Lab**, an independent software lab signed M.M. For now, all DATACOMSAT software is free, educational and non-commercial. See the [charter](https://datacomsat.com/charter/).

---

## What's New in v0.2.4 — Security Hardening Release

Following an **internal red team audit** and a counter-audit of the fixes, v0.2.4 strengthens access to the local dashboard and the protection of the content it displays. All fixes published with v0.2.3 are retained. **v0.2.4 is the only supported version**; earlier versions are obsolete. Details: [`CHANGELOG.md`](CHANGELOG.md), [`SECURITY.md`](SECURITY.md) and the [security advisory](https://github.com/DATACOMSAT/verifynet/security/advisories).

Changes in v0.2.4: security hardening of the local dashboard; release packaging cleaned up. Third-party licence notices are listed in [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md). A small number of low-severity hardening items are scheduled for the next release.

---

## What's New in v0.2.3 — Security Hardening Release

Following an **internal red team audit** and a counter-audit of the fixes, v0.2.3 hardens the local dashboard and the release distribution. Earlier versions (v0.1.0 to v0.2.2) are obsolete and have been removed from this repository; v0.2.3 has since been superseded by v0.2.4. Details: [`CHANGELOG.md`](CHANGELOG.md), [`SECURITY.md`](SECURITY.md) and the [security advisory](https://github.com/DATACOMSAT/verifynet/security/advisories).

Security fixes in v0.2.3 (affected: VerifyNet <= 0.2.2, patched: 0.2.3): see [CHANGELOG.md](CHANGELOG.md) for the per-finding summary. Release checksums are now signed with Ed25519. The per-finding summary is in [`CHANGELOG.md`](CHANGELOG.md). A small number of low-severity hardening items are scheduled for the next release.

---

## What's New in v0.2.2

- **Clean Stop Lifecycle (Zero Spurious Fetch Errors)**: clicking **Stop** (`Arrêter` / `Stop` / `إيقاف`) immediately halts all auto-refresh timers, aborts in-flight requests, clears any error state, disables `Refresh` / `Pause` / `Stop` cleanly (`Arrêté` / `Stopped` / `تم الإيقاف`), and displays a calm neutral **Stopped cleanly** banner without ever triggering `Failed to fetch`.
- **Full 3-Language i18n (FR / EN / AR) & Crisp Arabic RTL Shaping**:
  - Fixed Chromium/Edge cursive Arabic glyph joining in RTL (`letter-spacing: 0 !important`, proportional Arabic typography, isolated `dir="ltr"` technical tokens).
  - Localized 100% of backend dynamic posture, audit, and TLS strings via `?lang=fr|en|ar` with clear plain-language summaries in French, English, and Arabic.
  - Corrected Arabic action wording (`إيقاف` for Stop, `تم الإيقاف` when stopped).
- **Anti-Auto-Translate Protection & Language Persistence**: added `translate="no"`, `class="notranslate"`, `<meta name="google" content="notranslate">`, and `Content-Language` headers to prevent Chrome/Edge auto-translate collisions; honors browser `localStorage` and OS locale by default.
- **Customizable & Securely Saveable Notifications**: per-category toggles (posture, network, TLS, system), minimum severity filter, toast duration (3/5/8/12 s or sticky), history retention (50/100/250), editable notes per event, reset defaults, all persisted in `localStorage`. Export a SHA-256 integrity-checked JSON, or a secure encrypted backup (`.vnet-notif.enc.json`, PBKDF2-SHA256 250,000 iterations + AES-256-GCM via the browser Web Crypto API, passphrase never stored); import verifies integrity and rejects tampered files or wrong passphrases. Optional privacy mask before export.
- **In-Page Notification Center**: toast stack (bottom-right in LTR, bottom-left in RTL, auto-dismiss after 5 s, click to dismiss) plus a header bell with unread badge and a log with Clear all — for posture gaps/score changes, new inbound connections or ARP neighbors, deprecated TLS 1.0/1.1, hash computed/copied, privacy mask toggles and clean engine stop. Toasts can be disabled in Settings (persisted). Never uses the browser Notification API.
- **Windows PowerShell Console Menu Polish**: replaced raw Arabic text in `conhost.exe` menu option `[9]` with clean ASCII `AR (Arabic)` so Windows consoles never display reversed disconnected glyphs.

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
  - **Official CVE & Security Advisories Reference Card**: 37 verified static links — global standards first, then regional CERTs worldwide (Europe, Americas, Asia-Pacific, MENA, Africa, Eurasia) and OS/vendor bulletins — with region filters (zero background network calls).

---

## Downloads — v0.2.4

Official release: [**VerifyNet v0.2.4 on GitHub Releases**](https://github.com/DATACOMSAT/verifynet/releases/tag/v0.2.4). The same files are mirrored in [`releases/v0.2.4/`](releases/v0.2.4/), with [`SHA256SUMS.txt`](releases/v0.2.4/SHA256SUMS.txt), its Ed25519 signature [`SHA256SUMS.txt.sig`](releases/v0.2.4/SHA256SUMS.txt.sig) and the public key [`datacomsat-release-ed25519.pub.pem`](releases/v0.2.4/datacomsat-release-ed25519.pub.pem):

| Platform | File | Notes |
|---|---|---|
| Windows x64 | `verifynet-v0.2.4-windows-amd64.exe` | Double-click opens interactive menu (`[1]` launches Visual Dashboard, `[9]` switches FR/EN/AR) |
| Linux x64 | `verifynet-v0.2.4-linux-amd64` | Static binary (`CGO_ENABLED=0`) |
| Linux ARM64 | `verifynet-v0.2.4-linux-arm64` | Static binary (`CGO_ENABLED=0`) |
| Debian / Ubuntu x64 | `verifynet_0.2.4_amd64.deb` | Includes `/usr/bin/verifynet`, icon & `.desktop` launcher |
| Debian / Ubuntu ARM64 | `verifynet_0.2.4_arm64.deb` | Includes `/usr/bin/verifynet`, icon & `.desktop` launcher |

| File | SHA-256 |
|---|---|
| `verifynet-v0.2.4-windows-amd64.exe` | `a9dddc6e52b3fc5b2258992ce041d44b13106ec8bd3bae0fbb3fb2d4a22a7eed` |
| `verifynet-v0.2.4-linux-amd64` | `6e766d21580c340c914323e0e50864277008d6ae4679fc52dfd1d51e631b57dc` |
| `verifynet-v0.2.4-linux-arm64` | `b20e92bd471618488087b7f676528e6c891e1eb7e4ec367d52d048eac03168ae` |
| `verifynet_0.2.4_amd64.deb` | `16fc72d677522b6af53c357ce3dcd2189daf7e924b9e8d806311812b377991c6` |
| `verifynet_0.2.4_arm64.deb` | `4b419e95e68aa67dfa69b63559cf9443c1bc81e45a2e492b2a80e179b36621c9` |

### Verify the Ed25519 signature and checksums

Download the binaries, `SHA256SUMS.txt`, `SHA256SUMS.txt.sig` and `datacomsat-release-ed25519.pub.pem` into the same folder, then run (Linux, macOS, or Windows with OpenSSL 3.x):

```bash
# 1. Check that the checksum list was signed by the DATACOMSAT release key
openssl pkeyutl -verify -pubin -inkey datacomsat-release-ed25519.pub.pem -rawin -in SHA256SUMS.txt -sigfile SHA256SUMS.txt.sig
#    expected output: Signature Verified Successfully

# 2. Check each binary against the signed checksum list
sha256sum -c SHA256SUMS.txt
```

On Windows PowerShell, step 2 can be done with `Get-FileHash .\verifynet-v0.2.4-windows-amd64.exe -Algorithm SHA256` and compared with the matching line of `SHA256SUMS.txt`.

**Release public key fingerprint** (SHA-256 of the PEM file): `cdd7f2f77ef2892d5071a3023e9d2d46c2c05dc6c6258d9434c7c1ae483f8fce`. Compare it with the fingerprint published on <https://datacomsat.com/security/>.

If the signature does not verify, do not run the files.

---

## Quick Start

```bash
# Launch the local visual dashboard in your browser (127.0.0.1 only)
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

These links are informational references only. DATACOMSAT Lab is not affiliated with the organisations listed.

VerifyNet never performs background network calls; these 37 official portals are static references, ordered global standards first, then regional CERTs worldwide, then OS/vendor bulletins. The dashboard Settings page groups them with region filters.

**Global standards & vulnerability databases**
- CVE.org: https://www.cve.org/
- NIST NVD: https://nvd.nist.gov/
- FIRST / CVSS: https://www.first.org/cvss/
- CISA KEV: https://www.cisa.gov/known-exploited-vulnerabilities-catalog
- CERT/CC (SEI): https://kb.cert.org/vuls/
- OWASP: https://owasp.org/

**Europe**
- ENISA (EU): https://www.enisa.europa.eu/
- NCSC (UK): https://www.ncsc.gov.uk/section/keep-up-to-date/threat-reports
- BSI / CERT-Bund (Germany): https://www.bsi.bund.de/EN/
- CERT-FR / ANSSI (France): https://www.cert.ssi.gouv.fr/
- NCSC-NL (Netherlands): https://english.ncsc.nl/
- NCSC-CH (Switzerland): https://www.ncsc.admin.ch/ncsc/en/home.html
- CERT-UA (Ukraine): https://cert.gov.ua/
- CERT-SE (Sweden): https://www.cert.se/
- NCSC-FI (Finland): https://www.kyberturvallisuuskeskus.fi/en
- NCSC-NO (Norway): https://nsm.no/fagomrader/digital-sikkerhet/nasjonalt-cybersikkerhetssenter/
- CFCS (Denmark): https://www.cfcs.dk/en/

**Americas**
- NSA Cybersecurity Advisories (USA): https://www.nsa.gov/Press-Room/Cybersecurity-Advisories-Guidance/
- Canadian Centre for Cyber Security: https://www.cyber.gc.ca/en/alerts-advisories
- CERT.br (Brazil): https://cert.br/

**Asia-Pacific**
- JPCERT/CC (Japan): https://www.jpcert.or.jp/english/
- ACSC (Australia): https://www.cyber.gov.au/about-us/view-all-content/alerts-and-advisories
- CNCERT/CC (China): https://www.cert.org.cn/publish/english/index.html
- CNVD (China): https://www.cnvd.org.cn/
- CERT-In (India): https://www.cert-in.org.in/
- KrCERT/CC (South Korea): https://www.boho.or.kr/en/main.do
- SingCERT (Singapore): https://www.csa.gov.sg/alerts-and-advisories

**Middle East & North Africa**
- NCA (Saudi Arabia): https://nca.gov.sa/en/
- aeCERT / TDRA (UAE): https://tdra.gov.ae/en/About/tdra-sectors/information-and-digital-government/aecert

**Africa & Eurasia**
- AfricaCERT: https://www.africacert.org/
- BDU FSTEC (Russia): https://bdu.fstec.ru/

**OS & vendor security bulletins**
- Microsoft MSRC: https://msrc.microsoft.com/update-guide
- Apple Security Releases: https://support.apple.com/en-us/100100
- Android Security Bulletins: https://source.android.com/docs/security/bulletin
- Ubuntu Security Notices: https://ubuntu.com/security/notices
- Debian Security Advisories: https://www.debian.org/security/
- Red Hat Security Advisories: https://access.redhat.com/security/security-updates/security-advisories

---

## Security & Privacy

- **Read-Only & Defensive**: never scans other hosts, never injects packets, never modifies firewall, antivirus, or OS settings.
- **Zero Telemetry**: makes no outbound calls unless you explicitly run `net tls` or `net dns` against a target host.
- **Loopback-Only UI**: the local dashboard is available only on the user's own computer; access control was strengthened in v0.2.4.
- **Closed-Source Freeware**: free to use and redistribute unmodified with `LICENSE`; source code is proprietary (`© 2026 M.M — DATACOMSAT. All Rights Reserved.`). See [`LICENSE`](LICENSE) and [`SECURITY.md`](SECURITY.md).
