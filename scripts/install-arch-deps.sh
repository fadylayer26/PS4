#!/usr/bin/env bash
# Installs developer tools only into the external Arch USB root.
set -euo pipefail
refuse(){ echo "REFUSED: $*" >&2; exit 2; }
[[ -f /etc/arch-release ]] || refuse "not Arch Linux; do not run from ChromeOS VT2."
[[ "$(id -u)" -eq 0 ]] || refuse "run as root inside Arch on the USB system."
command -v findmnt >/dev/null || refuse "findmnt missing"
command -v lsblk >/dev/null || refuse "lsblk missing"
src="$(findmnt -nro SOURCE / | head -n1)"
[[ "$src" == /dev/* ]] || refuse "root source is not a block device: $src"
chain="$(lsblk -s -nr -o NAME,TRAN "$src" 2>/dev/null || true)"
[[ -n "$chain" ]] || refuse "cannot trace root backing device"
printf '%s\n' "$chain" | grep -Eiq 'mmcblk|mmc' && refuse "root appears to use eMMC"
printf '%s\n' "$chain" | awk '$NF=="usb"{ok=1} END{exit !ok}' || refuse "root is not positively identified as USB-backed"
echo "Verified Arch root is USB-backed: $src"
echo "Will install build tools into the external Arch USB installation only."
echo "This may update Arch packages; it does not install or write to ChromeOS."
read -r -p "Type INSTALL-ON-USB to continue: " answer
[[ "$answer" == INSTALL-ON-USB ]] || refuse "confirmation did not match"
pacman -Syu --needed base-devel cmake ninja git python clang llvm lld pkgconf vulkan-tools
