<!-- Copyright © 2026 M.M — DATACOMSAT. All rights reserved. -->

# Changelog — DATACOMSAT VerifyNet

All notable changes to the published VerifyNet binaries. Versions follow Semantic Versioning.

## [0.2.4] — 2026-12-30 — Security hardening release

Current and only supported version. Supersedes v0.2.3 and earlier versions, which are obsolete.

Following an **internal red team audit** and a counter-audit of the fixes, v0.2.4 strengthens access to the local dashboard and the protection of the content it displays. All fixes published with v0.2.3 are retained. No critical, high or medium-severity issue remains known in this release.

### Security fixes (affected: VerifyNet <= 0.2.3 · patched: 0.2.4)

| ID | Severity | CVSS v3.1 | CWE | Description |
|---|---|---|---|---|
| VERIFYNET-0.2.3-RT-01 | Low | 3.3 | CWE-214, CWE-598 | Protection of access to the local dashboard strengthened. |
| VERIFYNET-0.2.3-RT-03 (VN-05) | Low | 2.6 | CWE-693, CWE-79 | Content protection on the local dashboard tightened. |
| VERIFYNET-0.2.3-RT-05 | Info | 0.0 | CWE-200 | Release packaging cleaned up. |

### Documentation
- Third-party licence notices added (`THIRD_PARTY_NOTICES.md`).
- Licence: warranty and liability clause clarified; mandatory legal rights are not excluded.

### Notes
- A small number of low-severity hardening items are scheduled for the next release.
- Windows binaries are not yet Authenticode-signed; verify with the published SHA-256 + Ed25519 signature.

## [0.2.3] — 2026-12-30 — Security hardening release

Superseded by v0.2.4. This version superseded v0.1.0, v0.2.0, v0.2.1 and v0.2.2, which are obsolete and have been removed from this repository.

Findings come from an **internal red team audit**, followed by a counter-audit of the fixes that approved v0.2.3 for publication. No critical or high-severity issue remains.

### Security fixes (affected: VerifyNet <= 0.2.2 · patched: 0.2.3)

| ID | Severity | CVSS v3.1 | CWE | Description |
|---|---|---|---|---|
| VN-01 | High | 7.1 | CWE-350, CWE-352, CWE-384 | Access control on the local dashboard strengthened. |
| VN-03 | Low | 3.3 | CWE-59, CWE-363 | File output handling hardened. |
| VN-04 | Low | 3.3 | CWE-400 | Local server robustness improved. |
| VN-06 | Low | 2.0 | CWE-693 | Security headers applied consistently. |
| VN-08 | Low | 3.3 | CWE-426, CWE-427 | Windows system command handling hardened. |

### Distribution
- Release checksums are now signed with Ed25519 (`SHA256SUMS.txt.sig`, public key `datacomsat-release-ed25519.pub.pem`).
- Earlier release folders removed from the repository tree (normal commit, history preserved).
- Live-USB scripts now default to `releases/v0.2.3`.

### Notes
- A small number of low-severity hardening items are scheduled for the next release.
- Windows binaries are not yet Authenticode-signed; verify with the published SHA-256 + Ed25519 signature.

## [0.2.2] — 2026-12-27 — obsolete, withdrawn

Clean stop lifecycle, full FR/EN/AR interface, customizable notifications with encrypted backup.

## [0.2.1] — 2026-12-27 — obsolete, withdrawn

Non-admin Windows antivirus detection, calibrated posture score, network map, settings panel and multilingual UI.

## [0.2.0] — 2026-12-27 — obsolete, withdrawn

Custom logo, offline visual dashboard, PC posture comparator, flat-network and ARP audit, TLS 1.0/1.1 check.

## [0.1.0] — 2026-12-27 — obsolete, withdrawn

First freeware binary release.

---

© 2026 M.M — DATACOMSAT
