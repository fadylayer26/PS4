# Safety and storage policy

The intended development environment is Arch Linux ARM booted from the CM1406 removable USB drive.

- Never repartition internal storage, flash firmware, replace the ChromeOS kernel or modify bootloader state for OrbisARM.
- Never run the Arch dependency installer from ChromeOS VT2.
- `preflight.sh` is read-only.
- `install-arch-deps.sh` requires Arch, root, and a root block device positively identified by lsblk as USB-backed. It refuses eMMC and unknown roots, then asks for the exact confirmation `INSTALL-ON-USB`.
- Build scripts require `/run` to be tmpfs and place compiler output there.
- These checks prevent intentional persistent writes by these scripts; they cannot guarantee the firmware/host OS never writes to eMMC in the background.

Read every script before running it. Stop if a guard refuses to continue.
