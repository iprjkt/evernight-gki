# EvernightKernel-2.0-Unified (`tanzanite`)

Unified Android 12-5.10 (`5.10.269`) GKI 2.0 kernel for **Redmi Note 14 4G (`tanzanite`)**, supporting **GRUB Dual-Boot** between **Ubuntu Touch 24.04 (Halium 12)** and **Android (HyperOS)** with built-in **ReSukiSU + SUSFS v2.3.0** root (non-LKM).

> Looking for the Android daily/debugging ROM kernel (without Halium/AppArmor/VT)? See [`iprjkt/evernight-ksu`](https://github.com/iprjkt/evernight-ksu).

## Highlights

- **Version**: `5.10.269-EvernightKernel-2.0-Unified` (`LTO_CLANG_THIN`, `CFI_CLANG`, `SHADOW_CALL_STACK`, KMI-compatible)
- **Built-in Root & Stealth (HyperOS / Android)**:
  - **ReSukiSU** (`v4.2.0-rc2`, `CONFIG_KSU=y`, `CONFIG_KSU_MULTI_MANAGER_SUPPORT=y`) built directly into the kernel (non-LKM)
  - **SUSFS v2.3.0** (`CONFIG_KSU_SUSFS=y`) inline hooks (`sus_path`, `sus_mount`, `sus_kstat`, `spoof_uname`, `spoof_cmdline_or_bootconfig`, `open_redirect`, `sus_map`)
  - **SELinux Enforcing** default LSM (`CONFIG_DEFAULT_SECURITY_SELINUX=y`)
- **Halium / Ubuntu Touch & GRUB Dual-Boot Support (`tanzanite_defconfig`)**:
  - **AppArmor** enabled alongside SELinux (`CONFIG_SECURITY_APPARMOR=y`)
  - **Bluetooth**: `CONFIG_BT_HCIVHCI=y` and `CONFIG_BT_BNEP=y` for Halium Bluetooth stack
  - **Early Boot Framebuffer & DRM**: `VT`, `VT_CONSOLE`, `FBCON`, `DRM_FBDEV_EMULATION`, and MTK LK `simplefb` handoff to `mediatek_drm` (powers the classic PC GNU GRUB dual-boot menu and skips `simplefb` in recovery)
- **Storage Reliability (`eb263839a`)**:
  - Default single-queue I/O scheduler set to **`mq-deadline`** (`mmcblk0`, `sdb`, `sdc`)
  - ADIOS v3.2.0 stall & accounting fixes in `block/adios.c`

## Build

```bash
git clone --recurse-submodules https://github.com/iprjkt/evernight-gki.git
cd evernight-gki
./build_halium.sh
```

Output artifacts are placed in `dist/halium/` (`Image`, `Image.gz`, `config`, `Module.symvers`).
