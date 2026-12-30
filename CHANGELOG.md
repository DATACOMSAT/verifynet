<!-- Copyright © 2026 M.M — DATACOMSAT. All rights reserved. -->

# Changelog — DATACOMSAT VerifyNet

All notable changes to the published VerifyNet binaries. Versions follow Semantic Versioning.

## [0.2.3] — 2026-12-30 — Security hardening release

Current and only supported version. Supersedes v0.1.0, v0.2.0, v0.2.1 and v0.2.2, which are obsolete and have been removed from this repository.

Findings come from an **internal red team audit** (v0.2.2), followed by a counter-audit of v0.2.3 that approved it for publication. No critical or high-severity issue remains.

### Security
- **VN-01 (High) — fixed.** The local dashboard now validates `Host`, `Origin` and `Sec-Fetch-Site` on every route, and `GET /` no longer serves the API session token unconditionally. The dashboard opens through a one-time launch key that sets an `HttpOnly; SameSite=Strict` session cookie. (CWE-350, CWE-352, CWE-384; OWASP ASVS V4.1.1, V3.4.3, V13.2.3)
- **VN-02 (Medium) — partially fixed.** `SHA256SUMS.txt` is now signed with an offline Ed25519 key (`SHA256SUMS.txt.sig` + `datacomsat-release-ed25519.pub.pem`). Windows Authenticode signing is not yet available (requires a commercial code-signing certificate). (CWE-345, CWE-347; ASVS V14.2.4, V10.3.2)
- **VN-03 (Low) — fixed.** `net watch --log` and `hash -o` refuse to write through symbolic links. (CWE-59, CWE-363; ASVS V12.3.1, V12.3.4)
- **VN-04 (Low) — fixed.** Full HTTP server timeouts (`ReadTimeout`, `WriteTimeout`, `IdleTimeout`). (CWE-400; ASVS V13.1.1, V11.1.4)
- **VN-05 (Low) — partially fixed.** `script-src 'unsafe-inline'` replaced by a per-response cryptographic nonce. `style-src 'unsafe-inline'` remains for layout style attributes. (CWE-693, CWE-79; ASVS V14.4.3)
- **VN-06 (Low) — fixed.** Security headers (CSP, `X-Frame-Options: DENY`, `X-Content-Type-Options: nosniff`, `Referrer-Policy`, `Cache-Control`) applied to every response, including 404, 403 and `/favicon.ico`. (CWE-693; ASVS V14.4.1, V14.4.7)
- **VN-07 (Low) — partially fixed.** Windows application manifest embedded (`asInvoker`, `longPathAware`). Control Flow Guard is not available with the standard Go PE linker used for this build. (CWE-693; ASVS V14.2.1)
- **VN-08 (Low) — fixed.** Built-in Windows utilities are called through absolute paths under the Windows system directory. (CWE-426, CWE-427; ASVS V14.2.1, V5.2.4)

### Known limitations (low severity)
- No Windows Authenticode signature: verify the Ed25519 signature of `SHA256SUMS.txt` instead.
- `style-src 'unsafe-inline'` kept in the dashboard CSP.
- No Control Flow Guard on the Windows binary (ASLR and DEP are enabled).
- The one-time launch key (`?key=`) is briefly visible on the command line of the browser launcher and stays in the address bar after use; it cannot be replayed once consumed. Planned for v0.2.4 (redirect after consumption). (CWE-214, CWE-598)

### Distribution
- Earlier release folders removed from the repository tree (normal commit, history preserved).
- Live-USB scripts now default to `releases/v0.2.3`.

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
