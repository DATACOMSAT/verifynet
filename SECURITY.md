<!-- Copyright © 2026 M.M — DATACOMSAT. All rights reserved. -->

# Security Policy

`verifynet` is a freeware local network audit and file integrity checker for Windows, Linux, Ubuntu and Debian, distributed as compiled binaries only.

## Supported versions

| Version | Supported          |
| ------- | ------------------ |
| 0.2.4   | :white_check_mark: |
| <= 0.2.3 | :x: (obsolete) |

Security fixes are provided for the latest release only: **v0.2.4**. Please upgrade from any earlier version.

## Security advisories

- [VerifyNet security advisories](https://github.com/DATACOMSAT/verifynet/security/advisories) — findings of our internal red team audit and their fixes, up to v0.2.4.
- [CHANGELOG.md](CHANGELOG.md) — per-finding summary.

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

Since v0.2.3, every release publishes `SHA256SUMS.txt`, its Ed25519 detached signature `SHA256SUMS.txt.sig`, and the release public key `datacomsat-release-ed25519.pub.pem`.

```bash
openssl pkeyutl -verify -pubin -inkey datacomsat-release-ed25519.pub.pem -rawin -in SHA256SUMS.txt -sigfile SHA256SUMS.txt.sig
sha256sum -c SHA256SUMS.txt
```

Release public key fingerprint (SHA-256 of the PEM file): `cdd7f2f77ef2892d5071a3023e9d2d46c2c05dc6c6258d9434c7c1ae483f8fce`.

Windows binaries are not yet Authenticode-signed; verify with the published SHA-256 + Ed25519 signature.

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
- Local dashboard with strengthened access control.
- Signed release checksums (Ed25519).
- No software is free of risk. If you find a vulnerability, please report it privately to security@datacomsat.com.
- Statically linked standalone binaries, built without compression packers.
- Files are hashed by streaming with a fixed-size buffer.

---

© 2026 M.M — DATACOMSAT
