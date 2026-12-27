#!/usr/bin/env bash
# Copyright © 2026 M.M — DATACOMSAT. All rights reserved.
# Build a bootable Debian Live ISO with verifynet preinstalled.
# Usage: sudo ./build-debian-live-iso.sh [suite=bookworm] [amd64|arm64]
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
exec bash "$HERE/build-live-iso-common.sh" debian "$@"
