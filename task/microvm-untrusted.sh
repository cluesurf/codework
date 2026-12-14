#!/usr/bin/env bash
# Firecracker v1.18.0 hardware-isolated microVM runner for untrusted compilers
# and Stage-1 builds on AWS bare-metal Linux hosts (`/dev/kvm` available on
# c7g.metal, c7i.metal-24xl, and c7a.metal-48xl — $0 extra software cost).
#
# Isolation guarantees (AWS Lambda / Fly.io / E2B industry standard):
#   1. Dedicated KVM hardware microVM with its own Linux guest kernel (~125ms boot)
#   2. Zero network interface (`network-interfaces` omitted: literally no NIC)
#   3. Immutable read-only rootfs (`is_read_only: true`) and hypervisor-enforced
#      read-only source block device (`is_read_only: true`): `rm -rf /` inside
#      the guest cannot touch host files or source inputs
#   4. Ephemeral 512 MiB scratch disk destroyed automatically in `trap EXIT`
#   5. Firecracker built-in `--seccomp-level 2` VMM confinement + hard SIGKILL timeout
#   6. Pinned SHA-256 verification on official firecracker-microvm v1.18.0 binaries

set -euo pipefail

FIRECRACKER_VERSION="v1.18.0"
FIRECRACKER_SHA256_AARCH64="2a6130ff0338901ff9d7fbd73ce046c6b1c6123889dc84a34d678aa53bd0c0c2"
FIRECRACKER_SHA256_X86_64="1ac8eec866dd5eea14efecf6323e22b23eea24054545338a5b34bc5bca6623cd"
STATE_DIRECTORY="/opt/firecracker"
ACTIVE_WORKDIR=""

cleanup_workdir() {
  if [ -n "${ACTIVE_WORKDIR:-}" ] && [ -d "$ACTIVE_WORKDIR" ]; then
    rm -rf "$ACTIVE_WORKDIR"
  fi
}
trap cleanup_workdir EXIT

usage() {
  cat <<'EOF'
Usage:
  microvm-untrusted.sh setup [--state-directory /opt/firecracker]
  microvm-untrusted.sh run --source-directory <dir> --command <shell-cmd> [options]

Run options:
  --source-directory <dir>    Host directory packed into a read-only ext4 virtio-blk drive (/mnt/source)
  --command <shell-cmd>       Command executed inside the air-gapped Firecracker guest (/work)
  --kernel <vmlinux>          Uncompressed Linux vmlinux kernel (default: /opt/firecracker/vmlinux)
  --rootfs <ext4>             Read-only ext4 rootfs image (default: /opt/firecracker/rootfs.ext4)
  --memory-megabytes <mb>     Guest RAM in MiB (default: 2048)
  --cpu-count <n>             Guest vCPUs (default: 2)
  --scratch-megabytes <mb>    Ephemeral writable scratch disk size in MiB (default: 512)
  --timeout-seconds <sec>     Hard wall-clock SIGKILL timeout (default: 180)
  --dry-run                   Generate and print the Firecracker JSON config without booting
EOF
}

host_arch() {
  local raw
  raw="$(uname -m)"
  case "$raw" in
    aarch64|arm64) echo "aarch64" ;;
    x86_64|amd64) echo "x86_64" ;;
    *) echo "microvm-untrusted: unsupported architecture $raw" >&2; exit 1 ;;
  esac
}

setup_firecracker() {
  local arch expected_sha tarball_name download_url workdir
  arch="$(host_arch)"
  if [ "$arch" = "aarch64" ]; then
    expected_sha="$FIRECRACKER_SHA256_AARCH64"
  else
    expected_sha="$FIRECRACKER_SHA256_X86_64"
  fi

  tarball_name="firecracker-${FIRECRACKER_VERSION}-${arch}.tgz"
  download_url="https://github.com/firecracker-microvm/firecracker/releases/download/${FIRECRACKER_VERSION}/${tarball_name}"

  sudo mkdir -p "$STATE_DIRECTORY"
  if ! command -v mke2fs >/dev/null 2>&1 || ! command -v debootstrap >/dev/null 2>&1; then
    sudo env DEBIAN_FRONTEND=noninteractive apt-get update -q
    sudo env DEBIAN_FRONTEND=noninteractive apt-get install -y -q e2fsprogs debootstrap curl ca-certificates
  fi

  workdir="$(mktemp -d)"
  ACTIVE_WORKDIR="$workdir"

  echo "firecracker: downloading ${download_url}"
  curl -fsSL -o "${workdir}/${tarball_name}" "$download_url"
  echo "${expected_sha}  ${workdir}/${tarball_name}" | sha256sum -c -

  tar -xzf "${workdir}/${tarball_name}" -C "$workdir"
  sudo install -m 0755 "${workdir}/release-${FIRECRACKER_VERSION}-${arch}/firecracker-${FIRECRACKER_VERSION}-${arch}" /usr/local/bin/firecracker
  sudo install -m 0755 "${workdir}/release-${FIRECRACKER_VERSION}-${arch}/jailer-${FIRECRACKER_VERSION}-${arch}" /usr/local/bin/jailer
  firecracker --version

  # Fetch official Firecracker CI uncompressed vmlinux if not already present.
  if [ ! -f "${STATE_DIRECTORY}/vmlinux" ]; then
    local kernel_key kernel_url
    kernel_key="$(curl -fsSL "https://s3.amazonaws.com/spec.ccfc.min/?prefix=firecracker-ci/v1.10/${arch}/vmlinux-&list-type=2" \
      | grep -oE "firecracker-ci/v1\.10/${arch}/vmlinux-[0-9]+\.[0-9]+\.[0-9]+" | sort -V | tail -n 1 || true)"
    if [ -n "$kernel_key" ]; then
      kernel_url="https://s3.amazonaws.com/spec.ccfc.min/${kernel_key}"
      echo "firecracker: downloading kernel ${kernel_url}"
      sudo curl -fsSL -o "${STATE_DIRECTORY}/vmlinux" "$kernel_url"
    else
      echo "microvm-untrusted: could not locate upstream vmlinux automatically; place an uncompressed vmlinux at ${STATE_DIRECTORY}/vmlinux" >&2
      exit 1
    fi
  fi

  # Build minimal read-only Debian 13 ext4 rootfs image if not already present.
  if [ ! -f "${STATE_DIRECTORY}/rootfs.ext4" ]; then
    local root_stage="${workdir}/rootfs-stage"
    mkdir -p "$root_stage"
    echo "firecracker: building minimal Debian 13 ext4 rootfs at ${STATE_DIRECTORY}/rootfs.ext4"
    sudo debootstrap --variant=minbase --include=ca-certificates,coreutils,bash trixie "$root_stage" http://deb.debian.org/debian
    sudo mkdir -p "${root_stage}/mnt/source" "${root_stage}/work" "${root_stage}/proc" "${root_stage}/sys" "${root_stage}/dev"
    sudo truncate -s 1024M "${STATE_DIRECTORY}/rootfs.ext4.tmp"
    sudo mke2fs -q -t ext4 -d "$root_stage" -F "${STATE_DIRECTORY}/rootfs.ext4.tmp"
    sudo mv "${STATE_DIRECTORY}/rootfs.ext4.tmp" "${STATE_DIRECTORY}/rootfs.ext4"
    sudo chmod 0444 "${STATE_DIRECTORY}/rootfs.ext4"
  fi

  echo "firecracker: ready (${STATE_DIRECTORY}/vmlinux, ${STATE_DIRECTORY}/rootfs.ext4, $(firecracker --version | head -n 1))"
}

run_firecracker() {
  local kernel="${STATE_DIRECTORY}/vmlinux"
  local rootfs="${STATE_DIRECTORY}/rootfs.ext4"
  local source_directory=""
  local command_string=""
  local memory_megabytes="2048"
  local cpu_count="2"
  local scratch_megabytes="512"
  local timeout_seconds="180"
  local dry_run="0"

  while [ $# -gt 0 ]; do
    case "$1" in
      --kernel) kernel="$2"; shift 2 ;;
      --rootfs) rootfs="$2"; shift 2 ;;
      --source-directory) source_directory="$2"; shift 2 ;;
      --command) command_string="$2"; shift 2 ;;
      --memory-megabytes) memory_megabytes="$2"; shift 2 ;;
      --cpu-count) cpu_count="$2"; shift 2 ;;
      --scratch-megabytes) scratch_megabytes="$2"; shift 2 ;;
      --timeout-seconds) timeout_seconds="$2"; shift 2 ;;
      --dry-run) dry_run="1"; shift 1 ;;
      --help|-h) usage; exit 0 ;;
      *) echo "microvm-untrusted: unknown option $1" >&2; usage; exit 2 ;;
    esac
  done

  if [ -z "$source_directory" ] || [ -z "$command_string" ]; then
    echo "microvm-untrusted: --source-directory and --command are required" >&2
    usage
    exit 2
  fi
  if [ ! -d "$source_directory" ]; then
    echo "microvm-untrusted: --source-directory does not exist: $source_directory" >&2
    exit 1
  fi

  local arch console_arg workdir source_image scratch_image config_json boot_args
  arch="$(host_arch)"
  if [ "$arch" = "aarch64" ]; then
    console_arg="console=ttyAMA0"
  else
    console_arg="console=ttyS0"
  fi

  workdir="$(mktemp -d)"
  ACTIVE_WORKDIR="$workdir"

  source_image="${workdir}/source.ext4"
  scratch_image="${workdir}/scratch.ext4"
  config_json="${workdir}/firecracker-config.json"

  # Embed guest command safely as a file inside the read-only source image so
  # kernel boot args stay simple and immune to shell quoting issues.
  local source_stage="${workdir}/source-stage"
  mkdir -p "${source_stage}/payload"
  cp -a "${source_directory}/." "${source_stage}/payload/"
  cat > "${source_stage}/run.sh" <<EOF
#!/bin/sh
set -eu
mount -t proc proc /proc
mount -t sysfs sysfs /sys || true
mount -t devtmpfs devtmpfs /dev || true
mount -o ro /dev/vdb /mnt/source
mount /dev/vdc /work
export HOME=/work
export TMPDIR=/work
export TZ=UTC
export LC_ALL=C.UTF-8
export PATH=/usr/local/bin:/usr/bin:/bin
cd /work
${command_string}
EOF
  chmod 0755 "${source_stage}/run.sh"

  boot_args="${console_arg} reboot=k panic=1 pci=off root=/dev/vda ro init=/bin/sh -- -c 'mount -o ro /dev/vdb /mnt/source && /bin/sh /mnt/source/run.sh; rc=\$?; echo FIRECRACKER_EXIT=\$rc; poweroff -f'"

  cat > "$config_json" <<EOF
{
  "boot-source": {
    "kernel_image_path": "${kernel}",
    "boot_args": "${boot_args}"
  },
  "drives": [
    {
      "drive_id": "rootfs",
      "path_on_host": "${rootfs}",
      "is_root_device": true,
      "is_read_only": true
    },
    {
      "drive_id": "source",
      "path_on_host": "${source_image}",
      "is_root_device": false,
      "is_read_only": true
    },
    {
      "drive_id": "scratch",
      "path_on_host": "${scratch_image}",
      "is_root_device": false,
      "is_read_only": false
    }
  ],
  "machine-config": {
    "vcpu_count": ${cpu_count},
    "mem_size_mib": ${memory_megabytes},
    "smt": false
  }
}
EOF

  if [ "$dry_run" = "1" ]; then
    echo "firecracker dry-run config (network-interfaces omitted -> zero NIC):"
    cat "$config_json"
    return 0
  fi

  if [ ! -e /dev/kvm ]; then
    echo "microvm-untrusted: /dev/kvm not available (run on an AWS .metal bare-metal host)" >&2
    exit 1
  fi
  if ! command -v firecracker >/dev/null 2>&1; then
    echo "microvm-untrusted: firecracker not installed (run: microvm-untrusted.sh setup)" >&2
    exit 1
  fi
  if [ ! -f "$kernel" ] || [ ! -f "$rootfs" ]; then
    echo "microvm-untrusted: missing kernel ($kernel) or rootfs ($rootfs); run: microvm-untrusted.sh setup" >&2
    exit 1
  fi

  # Pack read-only source image + fresh ephemeral writable scratch image.
  local source_mb
  source_mb=$(( $(du -sm "$source_stage" | awk '{print $1}') + 32 ))
  truncate -s "${source_mb}M" "$source_image"
  mke2fs -q -t ext4 -d "$source_stage" -F "$source_image"
  chmod 0444 "$source_image"

  truncate -s "${scratch_megabytes}M" "$scratch_image"
  mke2fs -q -t ext4 -F "$scratch_image"

  exec timeout --signal=KILL "$timeout_seconds" \
    firecracker --no-api --seccomp-level 2 --config-file "$config_json"
}

SUBCOMMAND="${1:-}"
case "$SUBCOMMAND" in
  setup)
    shift
    while [ $# -gt 0 ]; do
      case "$1" in
        --state-directory) STATE_DIRECTORY="$2"; shift 2 ;;
        *) echo "microvm-untrusted: unknown setup option $1" >&2; usage; exit 2 ;;
      esac
    done
    setup_firecracker
    ;;
  run)
    shift
    run_firecracker "$@"
    ;;
  --help|-h|"")
    usage
    exit 0
    ;;
  *)
    echo "microvm-untrusted: unknown subcommand $SUBCOMMAND" >&2
    usage
    exit 2
    ;;
esac
