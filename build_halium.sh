#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ -z "${CLANG_BIN:-}" ]; then
    if [ -x "/home/fxxyz73/toolchains/neutron-clang/bin/clang" ]; then
        CLANG_BIN="/home/fxxyz73/toolchains/neutron-clang/bin"
    else
        CLANG_BIN="/home/fxxyz73/tanzanite-halium/workdir/downloads/linux-x86/clang-r416183b/bin"
    fi
fi
KBT_DIR="${KBT_DIR:-/home/fxxyz73/tanzanite-halium/workdir/downloads/kernel-build-tools/linux-x86}"
DEFCONFIG="tanzanite_defconfig"
OUT_DIR="${ROOT}/out/halium"
DIST_DIR="${ROOT}/dist/halium"

if [ ! -x "${CLANG_BIN}/clang" ]; then
    echo "ERROR: clang not found at ${CLANG_BIN}/clang" >&2
    exit 1
fi

if [ ! -e "${ROOT}/KernelSU/.git" ]; then
    echo "ERROR: KernelSU submodule not initialized. Run: git submodule update --init --recursive" >&2
    exit 1
fi

export PATH="${CLANG_BIN}:${KBT_DIR}/bin:${PATH}"
export ARCH=arm64
export SUBARCH=arm64
export KBUILD_BUILD_USER="${KBUILD_BUILD_USER:-fxxyz73}"
export KBUILD_BUILD_HOST="${KBUILD_BUILD_HOST:-evernight}"

MAKE_FLAGS=(
    O="${OUT_DIR}"
    ARCH=arm64
    LLVM=1
    LLVM_IAS=1
    CC=clang
    LD=ld.lld
    AR=llvm-ar
    NM=llvm-nm
    OBJCOPY=llvm-objcopy
    OBJDUMP=llvm-objdump
    STRIP=llvm-strip
    READELF=llvm-readelf
    CROSS_COMPILE=aarch64-linux-gnu-
    CROSS_COMPILE_COMPAT=arm-linux-gnueabi-
    HOSTCC=gcc
    HOSTCXX=g++
    HOSTCFLAGS="-I${KBT_DIR}/include"
    HOSTLDFLAGS="-L${KBT_DIR}/lib64 -Wl,-rpath,${KBT_DIR}/lib64"
)

mkdir -p "${OUT_DIR}" "${DIST_DIR}"

echo "==> Configuring EvernightKernel-2.0-Unified (${DEFCONFIG})..."
make -C "${ROOT}" "${MAKE_FLAGS[@]}" "${DEFCONFIG}"

echo "==> Verifying Unified kernel config options..."
grep -E "^(CONFIG_LOCALVERSION|CONFIG_KSU=|CONFIG_KSU_SUSFS=|CONFIG_SECURITY_SELINUX=|CONFIG_SECURITY_APPARMOR=|CONFIG_DEFAULT_SECURITY|CONFIG_LSM=|CONFIG_BT_HCIVHCI|CONFIG_BT_BNEP=|CONFIG_FB_SIMPLE)" "${OUT_DIR}/.config"

echo "==> Building EvernightKernel-2.0-Unified (ReSukiSU+SUSFS + Halium)..."
make -C "${ROOT}" "${MAKE_FLAGS[@]}" -j"$(nproc)" Image Image.gz

cp -f "${OUT_DIR}/arch/arm64/boot/Image" "${DIST_DIR}/Image"
cp -f "${OUT_DIR}/arch/arm64/boot/Image.gz" "${DIST_DIR}/Image.gz"
cp -f "${OUT_DIR}/.config" "${DIST_DIR}/config"
cp -f "${OUT_DIR}/Module.symvers" "${DIST_DIR}/Module.symvers" 2>/dev/null || true

echo "==> EvernightKernel-2.0-Unified build complete:"
ls -lh "${DIST_DIR}/Image" "${DIST_DIR}/Image.gz"
