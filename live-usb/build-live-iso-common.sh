#!/usr/bin/env bash
# Copyright © 2026 M.M — DATACOMSAT. All rights reserved.
# Shared builder for a bootable Debian / Ubuntu Live ISO with verifynet preinstalled.
# Called by build-debian-live-iso.sh and build-ubuntu-live-iso.sh.
# Uses only the released binary package (.deb) — no source code is needed.
#
# Usage: build-live-iso-common.sh <debian|ubuntu> [suite] [amd64|arm64]
#   Environment: RELEASES_DIR (default: ../releases/v0.2.3), OUT_DIR (default: ./out)
set -euo pipefail

DISTRO="${1:?usage: $0 <debian|ubuntu> [suite] [arch]}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RELEASES_DIR="${RELEASES_DIR:-$HERE/../releases/v0.2.3}"
OUT_DIR="${OUT_DIR:-$HERE/out}"
VERSION="0.2.3"

case "$DISTRO" in
  debian) SUITE="${2:-bookworm}"; MODE="debian" ;;
  ubuntu) SUITE="${2:-noble}";    MODE="ubuntu" ;;
  *) echo "error: distro must be 'debian' or 'ubuntu'" >&2; exit 2 ;;
esac
ARCH="${3:-amd64}"
case "$ARCH" in amd64|arm64) ;; *) echo "error: arch must be amd64 or arm64" >&2; exit 2 ;; esac

DEB="$RELEASES_DIR/verifynet_${VERSION}_${ARCH}.deb"
if [ ! -f "$DEB" ]; then
  echo "error: package not found: $DEB" >&2
  echo "       download verifynet_${VERSION}_${ARCH}.deb from the verifynet Releases page" >&2
  exit 1
fi

for tool in lb debootstrap xorriso mksquashfs; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "error: '$tool' is missing. Install the build tools first:" >&2
    echo "       sudo apt update && sudo apt install -y live-build debootstrap xorriso squashfs-tools" >&2
    exit 1
  fi
done

if [ "$(id -u)" -ne 0 ]; then
  echo "error: live-build needs root privileges. Re-run with sudo." >&2
  exit 1
fi

# Optional integrity check of the package against SHA256SUMS.txt.
if [ -f "$RELEASES_DIR/SHA256SUMS.txt" ]; then
  ( cd "$RELEASES_DIR" && grep " verifynet_${VERSION}_${ARCH}\.deb\$" SHA256SUMS.txt | sha256sum -c - )
fi

WORK="$(mktemp -d -t verifynet-live-XXXXXX)"
cleanup() { cd / && ( cd "$WORK" && lb clean --purge >/dev/null 2>&1 ) || true; rm -rf "$WORK"; }
trap cleanup EXIT
cd "$WORK"

lb config noauto \
  --mode "$MODE" \
  --distribution "$SUITE" \
  --architectures "$ARCH" \
  --binary-images iso-hybrid \
  --archive-areas "main" \
  --debian-installer none \
  --apt-recommends false \
  --memtest none \
  --iso-application "verifynet rescue live ($DISTRO $SUITE)" \
  --iso-publisher "M.M - DATACOMSAT" \
  --iso-volume "VERIFYNET_LIVE"

# Embed the released .deb; live-build installs packages placed here into the live system.
mkdir -p config/packages.chroot config/includes.chroot/usr/share/doc/verifynet-live
cp "$DEB" config/packages.chroot/
cat > config/includes.chroot/usr/share/doc/verifynet-live/README.txt <<TXT
verifynet rescue live ($DISTRO $SUITE, $ARCH)
© 2026 M.M — DATACOMSAT — Freeware, All Rights Reserved.

Try:  verifynet --help
      verifynet net interfaces
      verifynet net ports
      verifynet hash -r /path/to/folder
TXT

lb build

mkdir -p "$OUT_DIR"
ISO_SRC="$(find . -maxdepth 1 -name '*.iso' -print | head -n1 || true)"
if [ -z "$ISO_SRC" ]; then
  echo "error: live-build finished but no ISO was produced" >&2
  exit 1
fi
ISO_DST="$OUT_DIR/verifynet-live-${DISTRO}-${SUITE}-${ARCH}.iso"
mv "$ISO_SRC" "$ISO_DST"
( cd "$OUT_DIR" && sha256sum "$(basename "$ISO_DST")" > "$(basename "$ISO_DST").sha256" )
echo "OK: $ISO_DST"
