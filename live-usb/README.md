<!-- Copyright © 2026 M.M — DATACOMSAT. All rights reserved. -->

# verifynet — bootable rescue USB (Debian / Ubuntu Live)

This folder builds a **bootable Debian or Ubuntu Live ISO** that already contains `verifynet`. Boot it from a USB stick to inspect a computer's network configuration and check file integrity **without installing anything and without writing to its disks** (a Live system runs from memory/USB).

The scripts embed the released binary package (`verifynet_0.1.0_<arch>.deb`) only. No source code is required or included.

## Files

| File | Purpose |
| --- | --- |
| `build-debian-live-iso.sh` | Builds the Debian Live ISO (default suite: `bookworm`). |
| `build-ubuntu-live-iso.sh` | Builds the Ubuntu Live ISO (default suite: `noble`, Ubuntu 24.04 LTS). |
| `build-live-iso-common.sh` | Shared build logic used by both scripts. |

## 1. Requirements

A Debian or Ubuntu machine (or VM) with internet access, about 10 GB of free disk space, and root rights:

```bash
sudo apt update
sudo apt install -y live-build debootstrap xorriso squashfs-tools
```

Download the matching `.deb` and `SHA256SUMS.txt` from the verifynet Releases page into `releases/v0.1.0/` next to this folder (this is the default layout of the repository), or point `RELEASES_DIR` to the folder that contains them.

## 2. Build the ISO

```bash
cd live-usb
sha256sum -c ../releases/v0.1.0/SHA256SUMS.txt      # optional: check the package first

sudo ./build-debian-live-iso.sh                     # Debian bookworm, amd64
sudo ./build-debian-live-iso.sh bookworm arm64      # Debian, ARM64
sudo ./build-ubuntu-live-iso.sh                     # Ubuntu 24.04 LTS (noble), amd64
sudo ./build-ubuntu-live-iso.sh noble arm64         # Ubuntu, ARM64
```

The ISO and its checksum are written to `live-usb/out/`:

```text
live-usb/out/verifynet-live-debian-bookworm-amd64.iso
live-usb/out/verifynet-live-debian-bookworm-amd64.iso.sha256
live-usb/out/verifynet-live-ubuntu-noble-amd64.iso
live-usb/out/verifynet-live-ubuntu-noble-amd64.iso.sha256
```

The build downloads the base system from the distribution mirrors, so the ISO contents depend on the mirror state at build time; the embedded `verifynet` package itself is always the verified release file.

## 3. Write the ISO to a USB stick

**Warning:** writing an image erases the whole USB stick. Check the device name carefully.

### Linux — `dd`

```bash
lsblk                                   # find the USB stick, e.g. /dev/sdX
sudo dd if=out/verifynet-live-debian-bookworm-amd64.iso of=/dev/sdX bs=4M status=progress conv=fsync
sync
```

### Windows — Rufus

1. Insert the USB stick and start [Rufus](https://rufus.ie/).
2. **Device**: select the USB stick.
3. **Boot selection**: click **SELECT** and choose the `.iso` file.
4. Leave the default options (the ISO is hybrid; if asked, choose **DD Image mode**).
5. Click **START** and confirm.

### Windows / macOS / Linux — balenaEtcher

1. Start balenaEtcher.
2. **Flash from file**: choose the `.iso`.
3. **Select target**: choose the USB stick.
4. **Flash!** and wait for validation.

## 4. Boot and use

1. Plug the USB stick into the computer to inspect.
2. Open the boot menu (often F12, F11, F10, Esc or F2 depending on the manufacturer) and choose the USB stick. On UEFI machines with Secure Boot issues, use the distribution's standard Live boot entry.
3. Choose the Live session (do not install).
4. Open a terminal and run:

```bash
verifynet --help
verifynet net interfaces
verifynet net ports
verifynet hash -r /media/*/important-folder -o /tmp/SUMS.txt
```

Nothing is written to the internal disks unless you explicitly save files there.

## License

Freeware — All Rights Reserved. See [../LICENSE](../LICENSE).

---

© 2026 M.M — DATACOMSAT
