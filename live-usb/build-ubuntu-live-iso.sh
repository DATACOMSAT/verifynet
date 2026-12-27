#!/usr/bin/env bash
# Copyright © 2026 M.M — DATACOMSAT. All rights reserved.
# Build a bootable Ubuntu Live ISO with verifynet preinstalled.
# Usage: sudo ./build-ubuntu-live-iso.sh [suite=noble] [amd64|arm64]
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
exec bash "$HERE/build-live-iso-common.sh" ubuntu "$@"
