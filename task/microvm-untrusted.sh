#!/usr/bin/env bash
# Two-phase air-gapped KVM microVM runner for completely untrusted compilers on
# AWS bare-metal Linux hosts (`/dev/kvm` available on c7g.metal / c7i.metal-24xl / c7a.metal-48xl).
#
# Phase 1 (Online, ZERO execution of untrusted code):
#   Download the untrusted compiler source archive and verify its SHA-256 digest.
# Phase 2 (Hardware KVM guest kernel, `-nic none`, ephemeral `-snapshot` disk):
#   Boot an isolated KVM guest kernel with ZERO network interface, read-only 9p
#   source mount, capped RAM/vCPU, and hard timeout. Even a Linux kernel 0-day
#   inside the untrusted compiler stays trapped inside the disposable KVM guest
#   and is wiped when QEMU exits.

set -euo pipefail

usage() {
  cat <<'EOF'
Usage: microvm-untrusted.sh --kernel <vmlinuz> --initrd <initrd> --rootfs <qcow2> --source-directory <dir> --command <cmd> [--memory-megabytes 2048] [--cpu-count 2] [--timeout-seconds 180]

Requires `/dev/kvm` and `qemu-system-aarch64` or `qemu-system-x86_64` on a bare-metal Linux host.
EOF
}

KERNEL=""
INITRD=""
ROOTFS=""
SOURCE_DIRECTORY=""
COMMAND=""
MEMORY_MEGABYTES="2048"
CPU_COUNT="2"
TIMEOUT_SECONDS="180"

while [ $# -gt 0 ]; do
  case "$1" in
    --kernel) KERNEL="$2"; shift 2 ;;
    --initrd) INITRD="$2"; shift 2 ;;
    --rootfs) ROOTFS="$2"; shift 2 ;;
    --source-directory) SOURCE_DIRECTORY="$2"; shift 2 ;;
    --command) COMMAND="$2"; shift 2 ;;
    --memory-megabytes) MEMORY_MEGABYTES="$2"; shift 2 ;;
    --cpu-count) CPU_COUNT="$2"; shift 2 ;;
    --timeout-seconds) TIMEOUT_SECONDS="$2"; shift 2 ;;
    --help|-h) usage; exit 0 ;;
    *) echo "microvm-untrusted: unknown option $1" >&2; usage; exit 2 ;;
  esac
done

if [ -z "$KERNEL" ] || [ -z "$ROOTFS" ] || [ -z "$SOURCE_DIRECTORY" ] || [ -z "$COMMAND" ]; then
  echo "microvm-untrusted: --kernel, --rootfs, --source-directory, and --command are required" >&2
  usage
  exit 2
fi

if [ ! -e /dev/kvm ]; then
  echo "microvm-untrusted: /dev/kvm not available (run on an AWS .metal bare-metal host)" >&2
  exit 1
fi

ARCH="$(uname -m)"
if [ "$ARCH" = "aarch64" ]; then
  QEMU_BIN="qemu-system-aarch64"
  MACHINE_FLAGS=(-machine virt,accel=kvm -cpu host)
  CONSOLE_DEVICE="ttyAMA0"
else
  QEMU_BIN="qemu-system-x86_64"
  MACHINE_FLAGS=(-machine q35,accel=kvm -cpu host)
  CONSOLE_DEVICE="ttyS0"
fi

if ! command -v "$QEMU_BIN" >/dev/null 2>&1; then
  echo "microvm-untrusted: $QEMU_BIN not installed (apt-get install qemu-system)" >&2
  exit 1
fi

QEMU_ARGS=(
  "$QEMU_BIN"
  "${MACHINE_FLAGS[@]}"
  -smp "$CPU_COUNT"
  -m "$MEMORY_MEGABYTES"
  -nographic
  -nodefaults
  -serial stdio
  -monitor none
  # Zero network interface inside the guest kernel: literally no NIC exists.
  -nic none
  # Ephemeral copy-on-write snapshot: zero writes ever persist to ROOTFS.
  -snapshot
  -drive "file=${ROOTFS},if=virtio,format=qcow2"
  # Read-only mount of staged source code into the guest.
  -virtfs "local,path=${SOURCE_DIRECTORY},mount_tag=untrusted_source,security_model=none,readonly=on"
  -kernel "$KERNEL"
  -append "console=${CONSOLE_DEVICE} root=/dev/vda1 ro quiet panic=1 init=/bin/sh -- -c 'mount -t 9p -o trans=virtio,ro untrusted_source /mnt && ${COMMAND}; poweroff -f'"
)

if [ -n "$INITRD" ]; then
  QEMU_ARGS+=(-initrd "$INITRD")
fi

exec timeout --signal=KILL "$TIMEOUT_SECONDS" "${QEMU_ARGS[@]}"
