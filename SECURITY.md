<!-- Copyright © 2026 M.M — DATACOMSAT. All rights reserved. -->

# Security Policy

`verifynet` is a freeware local network audit and file integrity checker for Windows, Linux, Ubuntu and Debian, distributed as compiled binaries only.

## Supported versions

| Version | Supported          |
| ------- | ------------------ |
| 0.1.x   | :white_check_mark: |
| < 0.1   | :x:                |

Security fixes are provided for the latest release.

## Reporting a vulnerability

**Please do not open a public issue for security problems.**

Report vulnerabilities privately through one of these channels:

- **E-mail:** [security@datacomsat.com](mailto:security@datacomsat.com) (French or English).
- **GitHub Private Vulnerability Reporting:**
  1. Open this repository on GitHub.
  2. Go to **Security** → **Advisories** → **Report a vulnerability**.
  3. Describe the issue, the affected version and platform, and steps to reproduce.

The disclosure policy for DATACOMSAT projects is published at <https://datacomsat.com/security/>, and the machine-readable contact is <https://datacomsat.com/.well-known/security.txt> (RFC 9116).

Please include, when possible:

- the affected version, file name and platform;
- the type of issue (for example a crash on a crafted manifest, path handling, incorrect verification result);
- a minimal proof of concept or sample file;
- the potential impact.

## Verifying downloads

Every release publishes `SHA256SUMS.txt`. Check the SHA-256 of each downloaded file before running it (`sha256sum -c SHA256SUMS.txt` on Linux, `Get-FileHash` on Windows).

## Response SLA

| Step                                   | Target        |
| -------------------------------------- | ------------- |
| Acknowledgement of the report          | 7 days        |
| Initial assessment and severity triage | 14 days       |
| Fix or mitigation plan                 | 90 days       |
| Coordinated public disclosure          | after the fix |

## Scope

In scope: the released `verifynet` binaries and `.deb` packages, manifest and path handling, TLS/DNS inspection logic, and the Live-USB build scripts in this repository.

Out of scope: vulnerabilities in third-party servers inspected with `verifynet`, and issues that require an already compromised local machine.

## Security design

- Read-only network inspection; no modification of system configuration.
- No telemetry, no automatic update, no account.
- Statically linked standalone binaries, built without compression packers.
- Files are hashed by streaming with a fixed-size buffer.

---

© 2026 M.M — DATACOMSAT
