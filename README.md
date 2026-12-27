<!-- Copyright © 2026 M.M — DATACOMSAT. All rights reserved. -->

# verifynet

**Free local network audit and file integrity checker for Windows, Linux, Ubuntu and Debian — one standalone executable, nothing to install.**

`verifynet` combines two everyday checks in a single small tool:

- **Network audit (read-only):** local network interfaces, listening local ports, TLS certificate inspection and DNS lookups.
- **Security advisor (read-only):** an automated network security diagnostic with a security score and practical fixes, plus a real-time detector of new listening ports and incoming or external connections.
- **Live visuals:** colours, status badges, certificate validity gauges, hashing throughput and a live network traffic dashboard (download / upload gauges, peaks, sparkline).
- **File integrity:** streaming SHA-256 / SHA-512 hashing, manifest verification, and bit-for-bit comparison of two folders.

It is distributed as **freeware**: free to download and use, for personal and commercial purposes. No installer, no runtime, no account, no telemetry. The Windows `.exe` and the Linux binaries are statically linked and run on their own.

> Attribution: **© 2026 M.M — DATACOMSAT**

## Downloads

Get the files from the **Releases** page of this repository and check them against `SHA256SUMS.txt`.

| File | Platform |
| --- | --- |
| `verifynet-v0.1.0-windows-amd64.exe` | Windows 10 / 11 (64-bit) |
| `verifynet-v0.1.0-linux-amd64` | Linux x86-64 (any distribution) |
| `verifynet-v0.1.0-linux-arm64` | Linux ARM64 (Raspberry Pi OS 64-bit, ARM servers) |
| `verifynet_0.1.0_amd64.deb` | Ubuntu / Debian, 64-bit Intel/AMD |
| `verifynet_0.1.0_arm64.deb` | Ubuntu / Debian, ARM64 |
| `SHA256SUMS.txt` | SHA-256 checksums of all files above |

### Verify your download

Windows (PowerShell):

```powershell
Get-FileHash .\verifynet-v0.1.0-windows-amd64.exe -Algorithm SHA256
Get-Content .\SHA256SUMS.txt
```

Linux:

```bash
sha256sum -c SHA256SUMS.txt
```

The hash printed by PowerShell must match the line for your file in `SHA256SUMS.txt`.

## Windows — quick start

1. Download `verifynet-v0.1.0-windows-amd64.exe`.
2. **Double-click it**: an interactive menu opens, and the window waits for Enter before closing, so it never flashes shut.
3. Or open **Command Prompt** / **PowerShell** in the download folder and type commands, for example:

```powershell
.\verifynet-v0.1.0-windows-amd64.exe net ports
.\verifynet-v0.1.0-windows-amd64.exe net tls example.com
.\verifynet-v0.1.0-windows-amd64.exe hash -r C:\Users\Public\Documents -o SUMS.txt
```

Tip: rename the file to `verifynet.exe` to type shorter commands. Windows SmartScreen may ask for confirmation because the file is new; check the SHA-256 first.

## Linux — quick start

```bash
chmod +x verifynet-v0.1.0-linux-amd64
./verifynet-v0.1.0-linux-amd64 --help
./verifynet-v0.1.0-linux-amd64 net interfaces
```

## Ubuntu / Debian — install the .deb package

```bash
sudo apt install ./verifynet_0.1.0_amd64.deb     # or verifynet_0.1.0_arm64.deb
verifynet --help
man verifynet
```

The package installs `/usr/bin/verifynet`, the manual page and the documentation. Remove it with `sudo apt remove verifynet`.

## Commands

| Command | What it does |
| --- | --- |
| `verifynet net interfaces [--json]` | Local network interfaces: name, IPv4/IPv6, MAC, MTU, flags (UP, LOOPBACK, MULTICAST…). |
| `verifynet net ports [--proto tcp\|udp\|all] [--port N] [--json]` | Local listening ports (TCP LISTEN and bound UDP sockets), with PID when visible. |
| `verifynet net tls <host[:port]> [--timeout 10s] [--servername host] [--warn-days 30] [--json]` | TLS version, cipher suite, certificate chain, subject, issuer, SANs, validity dates, days remaining, SHA-256 fingerprint. |
| `verifynet net dns <domain> [--json]` | A, AAAA, CNAME, MX, NS and TXT records. |
| `verifynet net traffic [--interval 1s] [--duration 10s] [--iface name] [--json]` | Live network throughput: RX (download) and TX (upload) gauges refreshed every interval, peak rates, session volume and a sparkline of recent throughput. `--iface` selects one interface on Linux (Windows shows all interfaces combined). |
| `verifynet net audit [--json]` | Read-only security diagnostic: listening ports (loopback only vs exposed on all interfaces), established connections with external addresses, a **security score 0–100** with grade, and plain-language `[ACTION]` recommendations (bind to 127.0.0.1, block with Windows Defender Firewall or `ufw`, disable legacy services). |
| `verifynet net watch [--interval 2s] [--duration 20s] [--json]` | Takes a baseline of listening TCP ports and active connections, then reports `[ALERT]` lines for every new listening port, new incoming connection or new external connection, with remote IP:port, local port, PID when visible and an action hint. |
| `verifynet hash <path...> [--algo sha256\|sha512\|both] [-r] [-o manifest] [--json]` | Streaming hashes; manifest format `<hex>  <path>` (compatible with `sha256sum` / `sha512sum`). |
| `verifynet verify <manifest> [--algo sha256\|sha512\|both] [--root dir] [--json]` | Checks files against a manifest: OK / MISMATCH / MISSING. |
| `verifynet diff <dirA> <dirB> [--algo sha256\|sha512] [--json]` | Bit-for-bit folder comparison: identical, modified, only_in_a, only_in_b. |
| `verifynet menu` | Interactive menu for beginners. |
| `verifynet version` | Version. |
| `verifynet --no-color` | Disable colours (can be placed anywhere). Colours are also disabled by the `NO_COLOR` environment variable, when output is piped or redirected, and with `--json`. |
| `verifynet --help` | Help with examples. |

Options may be written before or after the file or host arguments.

### Examples

```bash
verifynet net ports --proto tcp --port 443
verifynet net tls mail.example.com:465 --warn-days 14 --json
verifynet net dns example.com
verifynet hash -r ./downloads -o SHA256SUMS.txt
verifynet verify SHA256SUMS.txt --root ./downloads
verifynet diff ./backup-a ./backup-b --algo sha512
verifynet net traffic --duration 10s
verifynet net audit
verifynet net watch --interval 2s --duration 20s
verifynet --no-color net tls example.com
```

### Exit codes

| Code | Meaning |
| --- | --- |
| 0 | Success, all checks passed |
| 1 | A check failed (verify mismatch or missing file, TLS certificate expired / invalid / untrusted / expiring soon) or runtime error |
| 2 | `diff`: differences found |
| 3 | Usage error (unknown command or invalid option) |

## Bootable rescue USB (Debian / Ubuntu Live)

The [`live-usb/`](live-usb/) folder contains reproducible scripts that build a Debian or Ubuntu **Live ISO with `verifynet` preinstalled**, plus step-by-step instructions to write the ISO to a USB stick with `dd`, Rufus or balenaEtcher. Boot the stick to audit a computer's network configuration and check file integrity without modifying its disks.

## Visual gauges and colours

- **Colours and badges:** on an interactive terminal, results use coloured badges such as `[OK]`, `[WARN]`, `[FAIL]`, `[UP]`, `[DOWN]` and `[LISTEN]`. Windows 10/11 consoles and Windows Terminal are supported natively.
- **TLS health gauge:** `net tls` shows a certificate validity bar (`[██████████░░] 78% · 70 days remaining`), green when healthy, amber when the certificate expires within `--warn-days`, red when expired or invalid, plus a TLS version badge (`TLS 1.3`, `TLS 1.2`…).
- **Throughput:** when run in a terminal, `hash`, `verify` and `diff` show a live progress and throughput gauge, then a summary (bytes processed, elapsed time, MB/s) on the error stream, so manifests written with `-o` and `--json` output stay clean.
- **Interactive menu:** after each action, the menu waits for Enter (`Press Enter to return to menu...`) before showing the menu again, so results stay readable. Menu options 9, 10 and 11 open the traffic dashboard, the security audit and the connection watch.

## Scope and limits

- Network checks are **read-only** and only look at the local machine or at the server you name. Standard checks need no administrator rights; on Linux, PIDs of sockets owned by other users may not be visible without elevated rights.
- `net tls` reports what the server presents; it is a diagnostic aid, not a full security audit.
- `net audit` and `net watch` are read-only advisors: they never change firewall rules, services or connections. Their findings are hints to review, not proof of an intrusion. PIDs of other users' sockets may require elevated rights on Linux.
- `diff` compares regular files and symbolic links; special files (sockets, devices) are skipped.
- Use `verifynet` only on systems and networks you own or are authorised to inspect.

## Security

See [SECURITY.md](SECURITY.md) for private vulnerability reporting.

## License

Freeware — All Rights Reserved. See [LICENSE](LICENSE).

---

© 2026 M.M — DATACOMSAT
