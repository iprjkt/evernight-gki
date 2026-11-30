# EvernightKernel GKI — Halium Edition (`tanzanite`)

Custom Android 12-5.10 (`5.10.269`) GKI 2.0 kernel for **Redmi Note 14 4G (`tanzanite`)**, dedicated to **Halium / Ubuntu Touch** builds.

> Looking for the Android kernel with **ReSukiSU + SUSFS** (Enforcing & Always Permissive)? See [`iprjkt/evernight-ksu`](https://github.com/iprjkt/evernight-ksu).

## Highlights

- **Base**: Linux `5.10.269` GKI 2.0 (`LTO_CLANG_THIN`, `CFI_CLANG`, `SHADOW_CALL_STACK`, KMI-compatible)
- **Halium / Ubuntu Touch Support (`tanzanite_defconfig`)**:
  - **AppArmor** enabled alongside SELinux default LSM (`CONFIG_SECURITY_APPARMOR=y`, `CONFIG_DEFAULT_SECURITY_SELINUX=y`)
  - **Bluetooth**: `CONFIG_BT_HCIVHCI=y` and `CONFIG_BT_BNEP=y` for Halium Bluetooth stack
  - **Early Boot Console & DRM**: `VT`, `VT_CONSOLE`, `FBCON`, `DRM_FBDEV_EMULATION`, and MTK LK `simplefb` handoff to `mediatek_drm` (automatically skipped in recovery)
- **Storage Reliability (`eb263839a`)**:
  - Default single-queue I/O scheduler set to **`mq-deadline`** (`mmcblk0`, `sdb`, `sdc`)
  - ADIOS v3.2.0 stall & accounting fixes in `block/adios.c`

## Build

```bash
git clone https://github.com/iprjkt/evernight-gki.git
cd evernight-gki
./build_halium.sh
```

Output artifacts are placed in `dist/halium/` (`Image`, `Image.gz`, `config`, `Module.symvers`).
