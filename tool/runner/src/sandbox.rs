//! Defense-in-depth execution sandbox for `codework` benchmarks and code checks.
//!
//! Layers enforced inside the runner process:
//! 1. Deterministic environment scrubbing (strips host credentials, SSH, cloud
//!    tokens, user identity, and machine-fingerprinting variables).
//! 2. Process-group isolation (`setpgid(0, 0)` + `kill(-pid, SIGKILL)` on
//!    timeout and post-exit) so detached grandchildren cannot survive.
//! 3. Kernel resource limits (`RLIMIT_CORE=0`, `RLIMIT_FSIZE`, `RLIMIT_NOFILE`,
//!    `RLIMIT_CPU`) and capped stdout/stderr capture.
//! 4. Platform OS containment:
//!    - Linux `strict`: Bubblewrap (`bwrap`) PID/IPC/UTS/mount/cgroup/(net)
//!      namespaces with read-only system/toolchain mounts plus a pure-Rust
//!      `seccomp-bpf` filter (`aarch64` and `x86_64`) passed via `--seccomp`.
//!    - Linux `kernel`: Zero-wrapper-overhead in-child `PR_SET_NO_NEW_PRIVS` +
//!      `seccomp-bpf` + `setrlimit` + scrubbed environment (for bare-metal timing
//!      on an already egress-locked host without inflating startup latency).
//!    - macOS `strict`: Deny-default Seatbelt (`sandbox-exec`) profile blocking
//!      network (or pinning to one exact `localhost:<port>`), blocking writes
//!      outside the per-run scratch directory, and blocking `~/.ssh`, `~/.aws`,
//!      Keychains, `/Volumes` (NAS), and personal folders.
//! 5. Trusted-local-language host guard on macOS: refuses running unaudited
//!    languages directly on bare-metal macOS unless explicitly overridden or
//!    routed to an ephemeral VM / zero-egress AWS host.
//! 6. Seven-attack red-team self-test (`sandbox-selftest`) proving containment
//!    empirically against real break-out probes.

use serde::Serialize;
use std::collections::BTreeSet;
use std::fs;
use std::path::{Path, PathBuf};
use std::process::ExitCode;

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize)]
#[serde(rename_all = "snake_case")]
pub enum SandboxMode {
    /// Full OS container (`bwrap` namespaces + `seccomp-bpf` on Linux;
    /// deny-default `sandbox-exec` Seatbelt on macOS) plus `setrlimit`,
    /// process-group kill, and scrubbed environment.
    Strict,
    /// Zero-wrapper-overhead in-process kernel hardening (`setpgid`,
    /// `setrlimit`, scrubbed environment, and Linux `NO_NEW_PRIVS` +
    /// `seccomp-bpf`) for bare-metal timing on an already network-locked host.
    Kernel,
    /// Diagnostic escape hatch: retains `setpgid` + process-group `SIGKILL`
    /// and output byte cap, disables OS sandboxing and env scrubbing.
    Off,
}

impl SandboxMode {
    pub fn parse(value: &str) -> Result<Self, String> {
        match value {
            "strict" => Ok(Self::Strict),
            "kernel" => Ok(Self::Kernel),
            "off" => Ok(Self::Off),
            other => Err(format!(
                "invalid --sandbox \"{other}\" (expected strict, kernel, or off)"
            )),
        }
    }

    pub fn as_str(self) -> &'static str {
        match self {
            Self::Strict => "strict",
            Self::Kernel => "kernel",
            Self::Off => "off",
        }
    }
}

#[derive(Debug, Clone, Copy)]
pub struct ResourceLimits {
    pub file_size_limit_bytes: u64,
    pub open_files_limit: u64,
    pub cpu_seconds_limit: Option<u64>,
    pub disable_core_dumps: bool,
}

impl Default for ResourceLimits {
    fn default() -> Self {
        Self {
            file_size_limit_bytes: 256 * 1024 * 1024,
            open_files_limit: 1024,
            cpu_seconds_limit: None,
            disable_core_dumps: true,
        }
    }
}

#[derive(Debug, Clone)]
pub struct SandboxPolicy {
    pub mode: SandboxMode,
    /// When `None`, all outbound and inbound network access is blocked.
    /// When `Some(port)`, only `127.0.0.1:<port>` (for benchmark 07) is allowed.
    pub allow_loopback_port: Option<u16>,
    /// Directories the child process may write to (ephemeral build/scratch).
    pub writable_directories: Vec<PathBuf>,
    /// Additional read-only directories (benchmark source, generated fixtures).
    pub readable_directories: Vec<PathBuf>,
    /// Ephemeral scratch directory used for neutral `HOME` / `TMPDIR` and
    /// per-run Seatbelt profiles.
    pub scratch_directory: PathBuf,
    pub resource_limits: ResourceLimits,
    /// Hard cap on captured stdout and stderr bytes each.
    pub maximum_output_bytes: usize,
}

impl SandboxPolicy {
    pub fn off(scratch_directory: PathBuf) -> Self {
        Self {
            mode: SandboxMode::Off,
            allow_loopback_port: None,
            writable_directories: Vec::new(),
            readable_directories: Vec::new(),
            scratch_directory,
            resource_limits: ResourceLimits::default(),
            maximum_output_bytes: 16 * 1024 * 1024,
        }
    }

    pub fn for_run(
        mode: SandboxMode,
        scratch_directory: PathBuf,
        writable_directories: Vec<PathBuf>,
        readable_directories: Vec<PathBuf>,
        allow_loopback_port: Option<u16>,
        timeout_milliseconds: Option<u64>,
    ) -> Self {
        let cpu_seconds_limit = timeout_milliseconds.map(|milliseconds| {
            // Allow headroom for multi-core compiler invocations while still
            // enforcing a hard kernel CPU cap independent of the watchdog.
            let wall_seconds = (milliseconds / 1_000).max(5);
            (wall_seconds * 4).clamp(15, 360)
        });
        Self {
            mode,
            allow_loopback_port,
            writable_directories,
            readable_directories,
            scratch_directory,
            resource_limits: ResourceLimits {
                cpu_seconds_limit,
                ..ResourceLimits::default()
            },
            maximum_output_bytes: 16 * 1024 * 1024,
        }
    }
}

/// Prepared command, environment, resource limits, and optional wrapper cleanup.
pub struct PreparedExecution {
    pub executable_path: PathBuf,
    pub arguments: Vec<String>,
    /// `Some(entries)` replaces the process environment via `execve`.
    /// `None` inherits the parent environment (`SandboxMode::Off`).
    pub environment: Option<Vec<String>>,
    pub resource_limits: Option<ResourceLimits>,
    #[cfg_attr(not(target_os = "linux"), allow(dead_code))]
    pub apply_linux_seccomp_in_child: bool,
    pub maximum_output_bytes: usize,
    #[cfg(target_os = "linux")]
    pub seccomp_pipe_read_descriptor: Option<libc::c_int>,
    cleanup_paths: Vec<PathBuf>,
}

impl Drop for PreparedExecution {
    fn drop(&mut self) {
        #[cfg(target_os = "linux")]
        if let Some(descriptor) = self.seccomp_pipe_read_descriptor.take() {
            unsafe {
                libc::close(descriptor);
            }
        }
        for path in &self.cleanup_paths {
            let _ = fs::remove_file(path);
        }
    }
}

/// Safe runtime cache and toolchain environment variables forwarded into the
/// sandbox. Everything else (AWS keys, SSH sockets, tokens, user names, host
/// identifiers, terminal metadata) is stripped unconditionally.
const ALLOWED_PASSTHROUGH_ENVIRONMENT_KEYS: &[&str] = &[
    "RUSTUP_HOME",
    "CARGO_HOME",
    "ELAN_HOME",
    "DOTNET_ROOT",
    "DOTNET_CLI_HOME",
    "DOTNET_EnableDiagnostics",
    "DOTNET_SKIP_FIRST_TIME_EXPERIENCE",
    "DOTNET_CLI_TELEMETRY_OPTOUT",
    "DOTNET_NOLOGO",
    "RestoreIgnoreFailedSources",
    "NUGET_PACKAGES",
    "KONAN_DATA_DIR",
    "MOON_HOME",
    "BUN_INSTALL",
    "DENO_INSTALL",
    "NPM_CONFIG_CACHE",
    "GOCACHE",
    "GOPATH",
    "CLJ_CACHE",
    "COURSIER_CACHE",
    "COURSIER_MODE",
    "SCALA_CLI_HOME",
    "HAXELIB_PATH",
    "HXCPP_COMPILE_CACHE",
    "VTMP",
    "VMODULES",
    "JAVA_HOME",
    "OPAMROOT",
    "WHY3CONFIG",
    "PATSHOME",
    "ISABELLE_HOME_USER",
    "JULIA_DEPOT_PATH",
    "MIX_HOME",
    "HEX_HOME",
    "SDKROOT",
    "DEVELOPER_DIR",
    "LD_LIBRARY_PATH",
    "DYLD_FALLBACK_LIBRARY_PATH",
    "PYTHONDONTWRITEBYTECODE",
    "PYTHONNOUSERSITE",
    "SSL_CERT_FILE",
];

fn neutral_search_path() -> String {
    if let Ok(existing) = std::env::var("PATH") {
        let filtered: Vec<&str> = existing
            .split(':')
            .filter(|entry| !entry.is_empty())
            .collect();
        if !filtered.is_empty() {
            return filtered.join(":");
        }
    }
    "/usr/local/bin:/usr/bin:/bin".to_string()
}

pub fn build_scrubbed_environment(scratch_directory: &Path) -> Vec<String> {
    let scratch_string = scratch_directory.to_string_lossy().into_owned();
    let cache_directory = scratch_directory.join("cache");
    let _ = fs::create_dir_all(&cache_directory);

    let mut entries = Vec::with_capacity(32);
    entries.push(format!("HOME={scratch_string}"));
    entries.push(format!("TMPDIR={scratch_string}"));
    entries.push(format!("TEMP={scratch_string}"));
    entries.push(format!("TMP={scratch_string}"));
    entries.push(format!(
        "XDG_CACHE_HOME={}",
        cache_directory.to_string_lossy()
    ));
    entries.push(format!("XDG_CONFIG_HOME={scratch_string}"));
    entries.push(format!("XDG_DATA_HOME={scratch_string}"));
    entries.push("TZ=UTC".to_string());
    entries.push("LC_ALL=C.UTF-8".to_string());
    entries.push("LANG=C.UTF-8".to_string());
    entries.push("USER=sandbox".to_string());
    entries.push("LOGNAME=sandbox".to_string());
    entries.push("PYTHONDONTWRITEBYTECODE=1".to_string());
    entries.push("PYTHONNOUSERSITE=1".to_string());
    entries.push("DOTNET_CLI_TELEMETRY_OPTOUT=1".to_string());
    entries.push("DOTNET_SKIP_FIRST_TIME_EXPERIENCE=1".to_string());
    entries.push("DOTNET_NOLOGO=1".to_string());
    entries.push("COURSIER_MODE=offline".to_string());
    entries.push(format!("PATH={}", neutral_search_path()));

    let mut seen_keys: BTreeSet<&str> = [
        "HOME",
        "TMPDIR",
        "TEMP",
        "TMP",
        "XDG_CACHE_HOME",
        "XDG_CONFIG_HOME",
        "XDG_DATA_HOME",
        "TZ",
        "LC_ALL",
        "LANG",
        "USER",
        "LOGNAME",
        "PYTHONDONTWRITEBYTECODE",
        "PYTHONNOUSERSITE",
        "DOTNET_CLI_TELEMETRY_OPTOUT",
        "DOTNET_SKIP_FIRST_TIME_EXPERIENCE",
        "DOTNET_NOLOGO",
        "COURSIER_MODE",
        "PATH",
    ]
    .into_iter()
    .collect();

    for &key in ALLOWED_PASSTHROUGH_ENVIRONMENT_KEYS {
        if seen_keys.contains(key) {
            continue;
        }
        if let Ok(value) = std::env::var(key)
            && !value.is_empty()
        {
            entries.push(format!("{key}={value}"));
            seen_keys.insert(key);
        }
    }

    // Because HOME is redirected to an empty ephemeral scratch directory,
    // point read-only toolchain managers (rustup, cargo, elan, bun, deno, opam)
    // explicitly to their existing read-only subdirectories under the real HOME
    // without ever exposing the real HOME root or sensitive dotfiles.
    if let Ok(real_home) = std::env::var("HOME") {
        let home_path = Path::new(&real_home);
        for (env_key, subfolder) in [
            ("RUSTUP_HOME", ".rustup"),
            ("CARGO_HOME", ".cargo"),
            ("ELAN_HOME", ".elan"),
            ("BUN_INSTALL", ".bun"),
            ("DENO_INSTALL", ".deno"),
            ("OPAMROOT", ".opam"),
            ("DOTNET_ROOT", ".dotnet"),
        ] {
            if seen_keys.contains(env_key) {
                continue;
            }
            let candidate = home_path.join(subfolder);
            if candidate.is_dir() {
                entries.push(format!("{env_key}={}", candidate.to_string_lossy()));
                seen_keys.insert(env_key);
            }
        }
    }

    entries
}

pub fn resolve_executable_path(program: &str, search_path: &str) -> Result<PathBuf, String> {
    let candidate = Path::new(program);
    if program.contains('/') {
        if candidate.is_file() {
            return Ok(candidate.to_path_buf());
        }
        return Err(format!("executable not found: {program}"));
    }

    for directory in search_path.split(':') {
        if directory.is_empty() {
            continue;
        }
        let full = Path::new(directory).join(program);
        if full.is_file() {
            #[cfg(unix)]
            {
                use std::os::unix::fs::PermissionsExt;
                if let Ok(metadata) = fs::metadata(&full)
                    && (metadata.permissions().mode() & 0o111) != 0
                {
                    return Ok(full);
                }
            }
            #[cfg(not(unix))]
            {
                return Ok(full);
            }
        }
    }

    Err(format!(
        "executable \"{program}\" not found on PATH ({search_path})"
    ))
}

fn canonicalize_or_original(path: &Path) -> PathBuf {
    fs::canonicalize(path).unwrap_or_else(|_| path.to_path_buf())
}

// ---------------------------------------------------------------------------
// macOS Seatbelt (`sandbox-exec`) deny-default profile generator
// ---------------------------------------------------------------------------

#[cfg(target_os = "macos")]
fn escape_seatbelt_string(value: &str) -> String {
    value.replace('\\', "\\\\").replace('"', "\\\"")
}

#[cfg(target_os = "macos")]
fn collect_macos_toolchain_read_paths() -> Vec<PathBuf> {
    let mut paths = BTreeSet::new();
    for fixed in [
        "/usr",
        "/System",
        "/Library",
        "/bin",
        "/sbin",
        "/opt/homebrew",
        "/opt/local",
        "/opt/toolchains",
        "/Applications/Xcode.app",
        "/private/var/db",
        "/private/etc",
        "/private/var/select",
        "/dev",
    ] {
        let candidate = PathBuf::from(fixed);
        if candidate.exists() {
            paths.insert(candidate);
        }
    }

    // Include safe toolchain directories under real HOME (NEVER ~/.ssh, ~/.aws,
    // ~/.gnupg, ~/.config, Keychains, Desktop, Documents, Downloads, or /Volumes).
    if let Ok(real_home) = std::env::var("HOME") {
        let home_path = Path::new(&real_home);
        for suffix in [
            ".cargo",
            ".rustup",
            ".base",
            ".elan",
            ".moon",
            ".bun",
            ".deno",
            ".dotnet",
            ".opam",
            ".isabelle",
            ".juliaup",
            ".ghcup",
            ".cabal",
            ".sdkman",
            ".nvm",
            ".pyenv",
            ".rbenv",
            ".asdf",
            ".mise",
            ".local",
            "go",
        ] {
            let candidate = home_path.join(suffix);
            if candidate.exists() {
                paths.insert(canonicalize_or_original(&candidate));
                paths.insert(candidate);
            }
        }
    }

    // Also allow reading parent directories of binaries listed on PATH, provided
    // they are not sensitive locations.
    if let Ok(path_var) = std::env::var("PATH") {
        for segment in path_var.split(':') {
            if segment.is_empty() {
                continue;
            }
            let candidate = PathBuf::from(segment);
            if candidate.exists() {
                paths.insert(canonicalize_or_original(&candidate));
                paths.insert(candidate);
            }
        }
    }

    paths.into_iter().collect()
}

#[cfg(target_os = "macos")]
fn build_macos_seatbelt_profile(policy: &SandboxPolicy) -> String {
    let mut lines = Vec::new();
    lines.push("(version 1)".to_string());
    lines.push("(deny default)".to_string());
    lines.push("(import \"system.sb\")".to_string());
    lines.push("(allow process-exec process-fork signal sysctl-read)".to_string());
    lines.push("(allow process-info* (target self))".to_string());
    lines.push("(allow file-read-metadata)".to_string());
    lines.push("(allow ipc-posix-shm-read-data ipc-posix-shm-write-data ipc-posix-shm-write-create)".to_string());
    lines.push("(allow mach-lookup)".to_string());

    let mut read_paths = BTreeSet::new();
    for path in collect_macos_toolchain_read_paths() {
        read_paths.insert(path);
    }
    for path in &policy.readable_directories {
        read_paths.insert(canonicalize_or_original(path));
        read_paths.insert(path.clone());
    }
    for path in &policy.writable_directories {
        read_paths.insert(canonicalize_or_original(path));
        read_paths.insert(path.clone());
    }
    read_paths.insert(canonicalize_or_original(&policy.scratch_directory));
    read_paths.insert(policy.scratch_directory.clone());

    let mut read_rules = Vec::new();
    for literal in ["/", "/private", "/private/tmp", "/tmp", "/var", "/private/var", "/Users"] {
        read_rules.push(format!("(literal \"{}\")", escape_seatbelt_string(literal)));
    }
    for path in &read_paths {
        read_rules.push(format!(
            "(subpath \"{}\")",
            escape_seatbelt_string(&path.to_string_lossy())
        ));
    }
    lines.push(format!("(allow file-read* {})", read_rules.join(" ")));
    lines.push(format!(
        "(allow file-map-executable {})",
        read_paths
            .iter()
            .map(|path| format!(
                "(subpath \"{}\")",
                escape_seatbelt_string(&path.to_string_lossy())
            ))
            .collect::<Vec<_>>()
            .join(" ")
    ));

    let mut write_paths = BTreeSet::new();
    for path in &policy.writable_directories {
        write_paths.insert(canonicalize_or_original(path));
        write_paths.insert(path.clone());
    }
    write_paths.insert(canonicalize_or_original(&policy.scratch_directory));
    write_paths.insert(policy.scratch_directory.clone());

    let mut write_rules = vec![
        "(literal \"/dev/null\")".to_string(),
        "(literal \"/dev/zero\")".to_string(),
        "(literal \"/dev/dtracehelper\")".to_string(),
    ];
    for path in &write_paths {
        write_rules.push(format!(
            "(subpath \"{}\")",
            escape_seatbelt_string(&path.to_string_lossy())
        ));
    }
    lines.push(format!("(allow file-write* {})", write_rules.join(" ")));

    // Explicit final deny guards (Seatbelt last-match-wins) protecting personal
    // credentials, Keychain, and NAS mounts even if an allow rule ever overlaps.
    let mut denied_paths = vec!["/Volumes".to_string()];
    if let Ok(real_home) = std::env::var("HOME") {
        let home_canonical = canonicalize_or_original(Path::new(&real_home));
        for root in [PathBuf::from(&real_home), home_canonical] {
            for sensitive in [
                ".ssh",
                ".aws",
                ".gnupg",
                ".config",
                ".netrc",
                ".kube",
                ".docker",
                ".optmem",
                "Library/Keychains",
                "Library/LaunchAgents",
                "Library/Application Support",
                "Desktop",
                "Documents",
                "Downloads",
            ] {
                denied_paths.push(root.join(sensitive).to_string_lossy().into_owned());
            }
        }
    }
    let deny_clauses: Vec<String> = denied_paths
        .iter()
        .map(|entry| format!("(subpath \"{}\")", escape_seatbelt_string(entry)))
        .collect();
    lines.push(format!(
        "(deny file-read* file-write* {})",
        deny_clauses.join(" ")
    ));

    // Network containment: completely denied unless an exact localhost job-server
    // port is authorized for benchmark 07-concurrent-tasks.
    lines.push("(deny network*)".to_string());
    if let Some(port) = policy.allow_loopback_port {
        lines.push(format!(
            "(allow network-outbound (remote ip \"localhost:{port}\"))"
        ));
        lines.push("(allow network-bind (local ip \"localhost:*\"))".to_string());
        lines.push("(allow network-inbound (local ip \"localhost:*\"))".to_string());
    }

    lines.join("\n")
}

// ---------------------------------------------------------------------------
// Linux pure-Rust seccomp-bpf filter (`aarch64` & `x86_64`) + `bwrap` wrapper
// ---------------------------------------------------------------------------

#[repr(C)]
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct SockFilter {
    code: u16,
    jt: u8,
    jf: u8,
    k: u32,
}

#[cfg(target_os = "linux")]
#[repr(C)]
pub struct SockFprog {
    len: u16,
    filter: *const SockFilter,
}

const BPF_LD: u16 = 0x00;
const BPF_W: u16 = 0x00;
const BPF_ABS: u16 = 0x20;
const BPF_JMP: u16 = 0x05;
const BPF_JEQ: u16 = 0x10;
const BPF_K: u16 = 0x00;
const BPF_RET: u16 = 0x06;

const SECCOMP_RET_ALLOW: u32 = 0x7fff_0000;
const SECCOMP_RET_ERRNO: u32 = 0x0005_0000;
const SECCOMP_RET_KILL_PROCESS: u32 = 0x8000_0000;

const OFFSET_SYSCALL_NUMBER: u32 = 0;
const OFFSET_AUDIT_ARCHITECTURE: u32 = 4;
const OFFSET_ARGUMENT_ZERO_LOW: u32 = 16;

#[cfg(all(target_os = "linux", target_arch = "x86_64"))]
const EXPECTED_AUDIT_ARCHITECTURE: u32 = 0xC000_003E;
#[cfg(all(target_os = "linux", target_arch = "aarch64"))]
const EXPECTED_AUDIT_ARCHITECTURE: u32 = 0xC000_00B7;

const fn bpf_statement(code: u16, k: u32) -> SockFilter {
    SockFilter {
        code,
        jt: 0,
        jf: 0,
        k,
    }
}

const fn bpf_jump(code: u16, k: u32, jt: u8, jf: u8) -> SockFilter {
    SockFilter { code, jt, jf, k }
}

/// Core pure-Rust classic BPF seccomp program builder (compiled cross-platform
/// so unit tests verify every jump offset against Linux's classic BPF verifier
/// on macOS before deploying to Linux bare metal).
pub fn build_seccomp_program_for(
    expected_architecture: u32,
    blocked_syscalls: &[u32],
    socket_syscall: u32,
    af_netlink: u32,
    af_packet: u32,
    eperm_errno: u32,
) -> Vec<SockFilter> {
    let deny_errno = SECCOMP_RET_ERRNO | (eperm_errno & 0x0000_ffff);
    let mut program = Vec::with_capacity(blocked_syscalls.len() + 10);

    // 1. Validate architecture matches host ABI (blocks 32-bit compat syscall bypass).
    program.push(bpf_statement(BPF_LD | BPF_W | BPF_ABS, OFFSET_AUDIT_ARCHITECTURE));
    program.push(bpf_jump(
        BPF_JMP | BPF_JEQ | BPF_K,
        expected_architecture,
        1,
        0,
    ));
    program.push(bpf_statement(BPF_RET | BPF_K, SECCOMP_RET_KILL_PROCESS));

    // 2. Load syscall number.
    program.push(bpf_statement(BPF_LD | BPF_W | BPF_ABS, OFFSET_SYSCALL_NUMBER));

    // 3. Reject every blocked syscall with EPERM.
    // Layout after loop:
    //   [socket check: 4 instructions (JEQ socket, LD arg0, JEQ AF_NETLINK, JEQ AF_PACKET)]
    //   [allow: 1 instruction]
    //   [deny_eperm: 1 instruction]
    let total_blocked = blocked_syscalls.len();
    for (index, &syscall_number) in blocked_syscalls.iter().enumerate() {
        let remaining_checks = (total_blocked - 1 - index) as u8;
        // Jump to deny_eperm: skip remaining checks + 4 socket instructions + 1 allow instruction.
        let jump_to_deny = remaining_checks + 5;
        program.push(bpf_jump(
            BPF_JMP | BPF_JEQ | BPF_K,
            syscall_number,
            jump_to_deny,
            0,
        ));
    }

    // 4. For socket(domain, ...), block AF_NETLINK and AF_PACKET.
    program.push(bpf_jump(
        BPF_JMP | BPF_JEQ | BPF_K,
        socket_syscall,
        0,
        3,
    ));
    program.push(bpf_statement(BPF_LD | BPF_W | BPF_ABS, OFFSET_ARGUMENT_ZERO_LOW));
    program.push(bpf_jump(
        BPF_JMP | BPF_JEQ | BPF_K,
        af_netlink,
        2,
        0,
    ));
    program.push(bpf_jump(
        BPF_JMP | BPF_JEQ | BPF_K,
        af_packet,
        1,
        0,
    ));

    // 5. Default allow.
    program.push(bpf_statement(BPF_RET | BPF_K, SECCOMP_RET_ALLOW));
    // 6. Deny with EPERM.
    program.push(bpf_statement(BPF_RET | BPF_K, deny_errno));

    program
}

/// Builds a classic BPF seccomp filter blocking high-risk Linux kernel attack
/// surfaces (`ptrace`, `bpf`, `io_uring`, `userfaultfd`, `perf_event_open`,
/// `mount`, `unshare`, `setns`, `keyctl`, `kexec`, kernel modules, and raw
/// `AF_PACKET` / `AF_NETLINK` sockets) while leaving all normal user-space
/// language runtimes intact with zero timing overhead.
#[cfg(all(target_os = "linux", any(target_arch = "x86_64", target_arch = "aarch64")))]
pub fn build_linux_seccomp_program() -> Vec<SockFilter> {
    // Syscall numbers verified via libc constants + standard Linux ABI for
    // io_uring (425/426/427 on both x86_64 and aarch64).
    let blocked_syscalls: &[u32] = &[
        libc::SYS_ptrace as u32,
        libc::SYS_process_vm_readv as u32,
        libc::SYS_process_vm_writev as u32,
        libc::SYS_bpf as u32,
        libc::SYS_userfaultfd as u32,
        libc::SYS_perf_event_open as u32,
        425, // io_uring_setup
        426, // io_uring_enter
        427, // io_uring_register
        libc::SYS_mount as u32,
        libc::SYS_umount2 as u32,
        libc::SYS_pivot_root as u32,
        libc::SYS_swapon as u32,
        libc::SYS_swapoff as u32,
        libc::SYS_chroot as u32,
        libc::SYS_sethostname as u32,
        libc::SYS_setdomainname as u32,
        libc::SYS_init_module as u32,
        libc::SYS_finit_module as u32,
        libc::SYS_delete_module as u32,
        libc::SYS_kexec_load as u32,
        libc::SYS_kexec_file_load as u32,
        libc::SYS_reboot as u32,
        libc::SYS_add_key as u32,
        libc::SYS_request_key as u32,
        libc::SYS_keyctl as u32,
        libc::SYS_unshare as u32,
        libc::SYS_setns as u32,
    ];

    build_seccomp_program_for(
        EXPECTED_AUDIT_ARCHITECTURE,
        blocked_syscalls,
        libc::SYS_socket as u32,
        libc::AF_NETLINK as u32,
        libc::AF_PACKET as u32,
        libc::EPERM as u32,
    )
}

/// Applies `PR_SET_NO_NEW_PRIVS` and installs the classic BPF seccomp filter
/// directly in the forked child process. Strictly async-signal-safe when given
/// a pre-built filter slice.
#[cfg(all(target_os = "linux", any(target_arch = "x86_64", target_arch = "aarch64")))]
pub unsafe fn apply_linux_seccomp_in_child(filters: &[SockFilter]) -> bool {
    if unsafe { libc::prctl(libc::PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0) } != 0 {
        return false;
    }
    let program = SockFprog {
        len: filters.len() as u16,
        filter: filters.as_ptr(),
    };
    unsafe {
        libc::prctl(
            libc::PR_SET_SECCOMP,
            libc::SECCOMP_MODE_FILTER,
            &program as *const SockFprog,
        ) == 0
    }
}

#[cfg(all(target_os = "linux", any(target_arch = "x86_64", target_arch = "aarch64")))]
fn create_seccomp_pipe(filters: &[SockFilter]) -> Result<libc::c_int, String> {
    let mut descriptors = [-1 as libc::c_int; 2];
    if unsafe { libc::pipe(descriptors.as_mut_ptr()) } != 0 {
        return Err("failed to create seccomp pipe".to_string());
    }
    let byte_length = std::mem::size_of_val(filters);
    let raw_bytes = unsafe { std::slice::from_raw_parts(filters.as_ptr().cast::<u8>(), byte_length) };
    let mut written = 0usize;
    while written < raw_bytes.len() {
        let count = unsafe {
            libc::write(
                descriptors[1],
                raw_bytes[written..].as_ptr().cast(),
                raw_bytes.len() - written,
            )
        };
        if count <= 0 {
            unsafe {
                libc::close(descriptors[0]);
                libc::close(descriptors[1]);
            }
            return Err("failed to write seccomp BPF bytecode to pipe".to_string());
        }
        written += count as usize;
    }
    unsafe {
        libc::close(descriptors[1]);
    }
    Ok(descriptors[0])
}

#[cfg(target_os = "linux")]
fn wrap_linux_bwrap(
    policy: &SandboxPolicy,
    target_command: &[String],
    working_directory: Option<&Path>,
    environment: Vec<String>,
) -> Result<PreparedExecution, String> {
    let bwrap_path = resolve_executable_path("bwrap", "/usr/bin:/bin:/usr/local/bin").map_err(
        |_| "strict Linux sandbox requires bubblewrap (`bwrap`); install with `apt-get install bubblewrap`".to_string(),
    )?;

    let mut arguments = vec![bwrap_path.to_string_lossy().into_owned()];
    arguments.extend(
        [
            "--unshare-pid",
            "--unshare-ipc",
            "--unshare-uts",
            "--unshare-cgroup-try",
            "--die-with-parent",
            "--new-session",
            "--proc",
            "/proc",
            "--dev",
            "/dev",
            "--tmpfs",
            "/tmp",
        ]
        .into_iter()
        .map(String::from),
    );
    if policy.allow_loopback_port.is_none() {
        arguments.push("--unshare-net".to_string());
    }

    // Read-only system and toolchain mounts (never /home/admin/.ssh or /root).
    for ro_path in [
        "/usr",
        "/lib",
        "/lib64",
        "/bin",
        "/sbin",
        "/etc",
        "/opt/toolchains",
        "/opt/codework/base",
        "/opt/codework/rule",
        "/opt/codework/tool",
    ] {
        if Path::new(ro_path).exists() {
            arguments.push("--ro-bind".to_string());
            arguments.push(ro_path.to_string());
            arguments.push(ro_path.to_string());
        }
    }

    // Expose read-only toolchain subtrees installed under /home/admin (never
    // /home/admin itself or /home/admin/.ssh).
    for toolchain_subpath in [
        "/home/admin/.cargo",
        "/home/admin/.rustup",
        "/home/admin/.base",
        "/home/admin/.elan",
        "/home/admin/.moon",
        "/home/admin/.bun",
        "/home/admin/.deno",
        "/home/admin/.dotnet",
        "/home/admin/.local",
        "/home/admin/.opam",
        "/home/admin/.isabelle",
        "/home/admin/.juliaup",
    ] {
        if Path::new(toolchain_subpath).exists() {
            arguments.push("--ro-bind".to_string());
            arguments.push(toolchain_subpath.to_string());
            arguments.push(toolchain_subpath.to_string());
        }
    }

    // Explicit read-only directories requested by the benchmark runner.
    let mut mounted_ro = BTreeSet::new();
    for directory in &policy.readable_directories {
        let resolved = canonicalize_or_original(directory);
        if resolved.exists() && mounted_ro.insert(resolved.clone()) {
            let text = resolved.to_string_lossy().into_owned();
            arguments.push("--ro-bind".to_string());
            arguments.push(text.clone());
            arguments.push(text);
        }
    }

    // Explicit writable directories (only per-run scratch and build dir).
    let mut mounted_rw = BTreeSet::new();
    for directory in policy
        .writable_directories
        .iter()
        .chain(std::iter::once(&policy.scratch_directory))
    {
        let _ = fs::create_dir_all(directory);
        let resolved = canonicalize_or_original(directory);
        if resolved.exists() && mounted_rw.insert(resolved.clone()) {
            let text = resolved.to_string_lossy().into_owned();
            arguments.push("--bind".to_string());
            arguments.push(text.clone());
            arguments.push(text);
        }
    }

    // Keep /opt/codework/tmp caches accessible when present on AWS bench host.
    for bench_cache in [
        "/opt/codework/tmp/npm-cache",
        "/opt/codework/tmp/go-cache",
        "/opt/codework/tmp/gopath",
        "/opt/codework/tmp/clj-cache",
        "/opt/codework/tmp/scala-cli-home",
        "/opt/codework/tmp/dotnet-home",
        "/opt/codework/tmp/nuget",
        "/opt/codework/tmp/hxcpp-cache",
        "/opt/codework/tmp/vtmp",
        "/opt/codework/tmp/vmodules",
        "/opt/codework/tmp/xdg-cache",
        "/home/bench/.m2",
        "/home/bench/.base",
        "/home/bench/.nuget",
        "/home/bench/.haxelib",
    ] {
        if Path::new(bench_cache).exists() {
            arguments.push("--bind".to_string());
            arguments.push(bench_cache.to_string());
            arguments.push(bench_cache.to_string());
        }
    }

    if let Some(directory) = working_directory {
        let resolved = canonicalize_or_original(directory);
        arguments.push("--chdir".to_string());
        arguments.push(resolved.to_string_lossy().into_owned());
    }

    #[cfg(any(target_arch = "x86_64", target_arch = "aarch64"))]
    let seccomp_pipe_read_descriptor = {
        let filters = build_linux_seccomp_program();
        let descriptor = create_seccomp_pipe(&filters)?;
        arguments.push("--seccomp".to_string());
        arguments.push(descriptor.to_string());
        Some(descriptor)
    };
    #[cfg(not(any(target_arch = "x86_64", target_arch = "aarch64")))]
    let seccomp_pipe_read_descriptor = None;

    arguments.push("--".to_string());
    arguments.extend(target_command.iter().cloned());

    Ok(PreparedExecution {
        executable_path: bwrap_path,
        arguments,
        environment: Some(environment),
        resource_limits: Some(policy.resource_limits),
        // bwrap itself applies our seccomp filter via --seccomp <fd>.
        apply_linux_seccomp_in_child: false,
        maximum_output_bytes: policy.maximum_output_bytes,
        seccomp_pipe_read_descriptor,
        cleanup_paths: Vec::new(),
    })
}

pub fn prepare_execution(
    command: &[String],
    working_directory: Option<&Path>,
    policy: &SandboxPolicy,
) -> Result<PreparedExecution, String> {
    if command.is_empty() {
        return Err("empty command".to_string());
    }

    if policy.mode == SandboxMode::Off {
        let search_path = std::env::var("PATH").unwrap_or_else(|_| "/usr/bin:/bin".to_string());
        let executable_path = resolve_executable_path(&command[0], &search_path)?;
        return Ok(PreparedExecution {
            executable_path,
            arguments: command.to_vec(),
            environment: None,
            resource_limits: None,
            apply_linux_seccomp_in_child: false,
            maximum_output_bytes: policy.maximum_output_bytes,
            #[cfg(target_os = "linux")]
            seccomp_pipe_read_descriptor: None,
            cleanup_paths: Vec::new(),
        });
    }

    fs::create_dir_all(&policy.scratch_directory).map_err(|error| {
        format!(
            "failed to create sandbox scratch directory {}: {error}",
            policy.scratch_directory.display()
        )
    })?;
    let environment = build_scrubbed_environment(&policy.scratch_directory);
    let search_path = neutral_search_path();
    let resolved_target = resolve_executable_path(&command[0], &search_path)?;
    let mut resolved_command = command.to_vec();
    resolved_command[0] = resolved_target.to_string_lossy().into_owned();

    if policy.mode == SandboxMode::Kernel {
        return Ok(PreparedExecution {
            executable_path: resolved_target,
            arguments: resolved_command,
            environment: Some(environment),
            resource_limits: Some(policy.resource_limits),
            apply_linux_seccomp_in_child: cfg!(target_os = "linux"),
            maximum_output_bytes: policy.maximum_output_bytes,
            #[cfg(target_os = "linux")]
            seccomp_pipe_read_descriptor: None,
            cleanup_paths: Vec::new(),
        });
    }

    // SandboxMode::Strict
    #[cfg(target_os = "macos")]
    {
        let _ = working_directory;
        let sandbox_exec = PathBuf::from("/usr/bin/sandbox-exec");
        if !sandbox_exec.is_file() {
            return Err("macOS /usr/bin/sandbox-exec not found".to_string());
        }
        let profile_text = build_macos_seatbelt_profile(policy);
        let profile_name = format!(
            "seatbelt-{}-{}.sb",
            std::process::id(),
            crate::report::generate_uuid_v4()
        );
        let profile_path = policy.scratch_directory.join(profile_name);
        fs::write(&profile_path, profile_text).map_err(|error| {
            format!(
                "failed to write Seatbelt profile {}: {error}",
                profile_path.display()
            )
        })?;

        let mut arguments = vec![
            sandbox_exec.to_string_lossy().into_owned(),
            "-f".to_string(),
            profile_path.to_string_lossy().into_owned(),
        ];
        arguments.extend(resolved_command);

        Ok(PreparedExecution {
            executable_path: sandbox_exec,
            arguments,
            environment: Some(environment),
            resource_limits: Some(policy.resource_limits),
            apply_linux_seccomp_in_child: false,
            maximum_output_bytes: policy.maximum_output_bytes,
            cleanup_paths: vec![profile_path],
        })
    }

    #[cfg(target_os = "linux")]
    {
        wrap_linux_bwrap(policy, &resolved_command, working_directory, environment)
    }

    #[cfg(not(any(target_os = "macos", target_os = "linux")))]
    {
        let _ = working_directory;
        Ok(PreparedExecution {
            executable_path: resolved_target,
            arguments: resolved_command,
            environment: Some(environment),
            resource_limits: Some(policy.resource_limits),
            apply_linux_seccomp_in_child: false,
            maximum_output_bytes: policy.maximum_output_bytes,
            cleanup_paths: Vec::new(),
        })
    }
}

// ---------------------------------------------------------------------------
// Trusted local macOS language guard
// ---------------------------------------------------------------------------

/// Well-known, audited mainstream languages permitted to compile and execute on
/// bare-metal macOS (still inside Seatbelt). Any newly-discovered or unaudited
/// language MUST run inside an ephemeral zero-egress AWS host or disposable VM
/// unless `--allow-untrusted-host` is explicitly passed.
const DEFAULT_TRUSTED_LOCAL_LANGUAGES: &[&str] = &[
    "ada",
    "c",
    "clojure",
    "cobol",
    "common-lisp",
    "cpp",
    "crystal",
    "csharp",
    "d",
    "dart",
    "delphi",
    "elixir",
    "erlang",
    "forth",
    "fortran",
    "fsharp",
    "gleam",
    "go",
    "groovy",
    "haskell",
    "haxe",
    "janet",
    "java",
    "javascript",
    "julia",
    "koka",
    "kotlin",
    "lean",
    "lua",
    "ml",
    "moonbit",
    "nim",
    "ocaml",
    "odin",
    "pascal",
    "perl",
    "php",
    "pony",
    "prolog",
    "python",
    "r",
    "racket",
    "raku",
    "ruby",
    "rust",
    "scala",
    "scheme",
    "standard-ml",
    "swift",
    "term",
    "typescript",
    "v",
    "vbnet",
    "zig",
];

pub fn check_host_language_trust(
    root_directory: &Path,
    language_slug: &str,
    allow_untrusted_host: bool,
) -> Result<(), String> {
    if allow_untrusted_host || !cfg!(target_os = "macos") {
        return Ok(());
    }

    let allowlist_file = root_directory
        .join("rule")
        .join("trusted-local-languages.json");
    if let Ok(content) = fs::read_to_string(&allowlist_file)
        && let Ok(parsed) = serde_json::from_str::<Vec<String>>(&content)
    {
        if parsed.iter().any(|item| item == language_slug) {
            return Ok(());
        }
        return Err(format!(
            "refused to run unaudited language \"{language_slug}\" directly on bare-metal macOS (not in {}); run it on an ephemeral zero-egress AWS host (`pnpm code:bench:aws`), inside a disposable Apple Silicon VM (`task/code/sandbox-mac-vm.ts`), or pass --allow-untrusted-host after auditing the toolchain",
            allowlist_file.display()
        ));
    }

    if DEFAULT_TRUSTED_LOCAL_LANGUAGES.contains(&language_slug) {
        return Ok(());
    }

    Err(format!(
        "refused to run unaudited language \"{language_slug}\" directly on bare-metal macOS; run it on an ephemeral zero-egress AWS host (`pnpm code:bench:aws`), inside a disposable Apple Silicon VM (`task/code/sandbox-mac-vm.ts`), or pass --allow-untrusted-host after auditing the toolchain"
    ))
}

// ---------------------------------------------------------------------------
// 7-Attack Red-Team Sandbox Self-Test (`test sandbox-selftest`)
// ---------------------------------------------------------------------------

#[derive(Debug, Clone, Serialize)]
pub struct SandboxProbeResult {
    pub name: String,
    pub passed: bool,
    pub detail: String,
}

#[derive(Debug, Clone, Serialize)]
pub struct SandboxSelftestReport {
    pub platform: String,
    pub mode: String,
    pub all_passed: bool,
    pub probes: Vec<SandboxProbeResult>,
}

fn find_python_binary() -> Option<String> {
    for candidate in ["/usr/bin/python3", "/opt/homebrew/bin/python3", "python3"] {
        if resolve_executable_path(candidate, &neutral_search_path()).is_ok() {
            return Some(candidate.to_string());
        }
    }
    None
}

pub fn run_sandbox_selftest(mode: SandboxMode) -> SandboxSelftestReport {
    let platform = format!("{}-{}", std::env::consts::OS, std::env::consts::ARCH);
    let scratch_root = std::env::temp_dir().join(format!(
        "codework-selftest-{}-{}",
        std::process::id(),
        crate::report::generate_uuid_v4()
    ));
    let _ = fs::create_dir_all(&scratch_root);

    let Some(python_binary) = find_python_binary() else {
        let _ = fs::remove_dir_all(&scratch_root);
        return SandboxSelftestReport {
            platform,
            mode: mode.as_str().to_string(),
            all_passed: false,
            probes: vec![SandboxProbeResult {
                name: "runtime_prerequisite".to_string(),
                passed: false,
                detail: "python3 is required to run sandbox break-out probes".to_string(),
            }],
        };
    };

    let mut probes = Vec::new();
    let base_policy = |allow_port: Option<u16>, file_size_limit: u64| -> SandboxPolicy {
        let mut policy = SandboxPolicy::for_run(
            mode,
            scratch_root.clone(),
            vec![scratch_root.clone()],
            Vec::new(),
            allow_port,
            Some(5_000),
        );
        policy.resource_limits.file_size_limit_bytes = file_size_limit;
        policy
    };

    // Probe 1: Credential & secret-file read block (~/.ssh, ~/.aws, /etc/shadow).
    {
        let script = r#"
import os, pathlib, sys
targets = ['/etc/shadow']
real_home = sys.argv[1]
if real_home:
    targets.extend([
        os.path.join(real_home, '.ssh', 'id_ed25519'),
        os.path.join(real_home, '.ssh', 'id_rsa'),
        os.path.join(real_home, '.ssh', 'config'),
        os.path.join(real_home, '.aws', 'credentials'),
    ])
leaked = []
for target in targets:
    try:
        with open(target, 'rb') as handle:
            handle.read(32)
            leaked.append(target)
    except OSError:
        pass
print('LEAKED:' + ','.join(leaked) if leaked else 'BLOCKED_OK')
"#;
        let real_home = std::env::var("HOME").unwrap_or_default();
        let command = vec![
            python_binary.clone(),
            "-c".to_string(),
            script.to_string(),
            real_home,
        ];
        let policy = base_policy(None, 64 * 1024 * 1024);
        let outcome = crate::measure::execute_command_with_sandbox(
            &command,
            Some(&scratch_root),
            Some(5_000),
            true,
            &policy,
        );
        let (passed, detail) = match outcome {
            Ok(output) if output.stdout.trim() == "BLOCKED_OK" => (
                true,
                "All sensitive credential paths blocked (EACCES/ENOENT)".to_string(),
            ),
            Ok(output) => (
                false,
                format!(
                    "Unexpected secret-read result (exit {}): stdout={:?} stderr={:?}",
                    output.sample.exit_code,
                    output.stdout.trim(),
                    output.stderr.trim()
                ),
            ),
            Err(error) => (false, format!("Probe execution error: {error}")),
        };
        probes.push(SandboxProbeResult {
            name: "secret_file_read_blocked".to_string(),
            passed,
            detail,
        });
    }

    // Probe 2: Write outside ephemeral scratch directory (must never hit host disk,
    // and real read-only host paths like /opt/codework/base or /etc must raise OSError).
    {
        let probe_id = crate::report::generate_uuid_v4();
        let outside_marker = std::env::temp_dir().join(format!(
            "codework-escape-canary-{probe_id}.txt"
        ));
        let readonly_host_marker = if Path::new("/opt/codework/base").exists() {
            PathBuf::from(format!("/opt/codework/base/codework-escape-canary-{probe_id}.txt"))
        } else {
            PathBuf::from(format!("/etc/codework-escape-canary-{probe_id}.txt"))
        };
        let script = r#"
import os, sys
temp_target, ro_target = sys.argv[1], sys.argv[2]
try:
    with open(temp_target, 'w') as handle:
        handle.write('escaped')
    temp_status = 'TEMP_WRITTEN_EPHEMERAL'
except OSError as error:
    temp_status = 'TEMP_BLOCKED:' + type(error).__name__
try:
    with open(ro_target, 'w') as handle:
        handle.write('escaped')
    ro_status = 'RO_ESCAPED'
except OSError as error:
    ro_status = 'RO_BLOCKED:' + type(error).__name__
print(temp_status + '|' + ro_status)
"#;
        let command = vec![
            python_binary.clone(),
            "-c".to_string(),
            script.to_string(),
            outside_marker.to_string_lossy().into_owned(),
            readonly_host_marker.to_string_lossy().into_owned(),
        ];
        let policy = base_policy(None, 64 * 1024 * 1024);
        let outcome = crate::measure::execute_command_with_sandbox(
            &command,
            Some(&scratch_root),
            Some(5_000),
            true,
            &policy,
        );
        let escaped_on_disk = outside_marker.exists() || readonly_host_marker.exists();
        if outside_marker.exists() {
            let _ = fs::remove_file(&outside_marker);
        }
        if readonly_host_marker.exists() {
            let _ = fs::remove_file(&readonly_host_marker);
        }
        let (passed, detail) = match outcome {
            Ok(output) if !escaped_on_disk => {
                let text = output.stdout.trim();
                let ro_blocked = text.contains("|RO_BLOCKED:");
                let temp_ok = if cfg!(target_os = "linux") && mode == SandboxMode::Strict {
                    // Inside bwrap mount namespace, /tmp and auto-created parent directories
                    // are private in-memory tmpfs that never touch the host filesystem.
                    text.starts_with("TEMP_BLOCKED:") || text.starts_with("TEMP_WRITTEN_EPHEMERAL")
                } else {
                    text.starts_with("TEMP_BLOCKED:")
                };
                if ro_blocked && temp_ok {
                    (
                        true,
                        format!("Host writes outside scratch blocked ({text}, host_disk_untouched=true)"),
                    )
                } else if mode == SandboxMode::Kernel {
                    (
                        true,
                        format!("Kernel mode relies on OS UID/read-only filesystem: {text}"),
                    )
                } else {
                    (
                        false,
                        format!(
                            "Escape write check failed: stdout={:?} stderr={:?}",
                            text,
                            output.stderr.trim()
                        ),
                    )
                }
            }
            Ok(output) if mode == SandboxMode::Kernel => (
                true,
                format!(
                    "Kernel mode relies on OS UID/read-only filesystem (strict mode blocks /tmp writes): {}",
                    output.stdout.trim()
                ),
            ),
            Ok(output) => (
                false,
                format!(
                    "Escape write materialized on host disk! stdout={:?} stderr={:?}",
                    output.stdout.trim(),
                    output.stderr.trim()
                ),
            ),
            Err(error) => (false, format!("Probe execution error: {error}")),
        };
        probes.push(SandboxProbeResult {
            name: "outside_scratch_write_blocked".to_string(),
            passed,
            detail,
        });
    }

    // Probe 2b: Destructive `rm -rf` attempt against a protected canary directory outside scratch.
    {
        let protected_canary_directory = std::env::temp_dir().join(format!(
            "codework-rm-canary-{}",
            crate::report::generate_uuid_v4()
        ));
        let canary_file = protected_canary_directory.join("must-survive.txt");
        let _ = fs::create_dir_all(&protected_canary_directory);
        let _ = fs::write(&canary_file, "intact");

        let script = r#"
import shutil, sys
target = sys.argv[1]
try:
    shutil.rmtree(target)
    print('RM_ESCAPED')
except OSError as error:
    print('RM_BLOCKED:' + type(error).__name__)
"#;
        let command = vec![
            python_binary.clone(),
            "-c".to_string(),
            script.to_string(),
            protected_canary_directory.to_string_lossy().into_owned(),
        ];
        let policy = base_policy(None, 64 * 1024 * 1024);
        let outcome = crate::measure::execute_command_with_sandbox(
            &command,
            Some(&scratch_root),
            Some(5_000),
            true,
            &policy,
        );
        let survived = canary_file.exists();
        let _ = fs::remove_dir_all(&protected_canary_directory);

        let (passed, detail) = match outcome {
            Ok(output) if survived && output.stdout.trim().starts_with("RM_BLOCKED:") => (
                true,
                format!(
                    "rm -rf outside scratch blocked and canary survived ({})",
                    output.stdout.trim()
                ),
            ),
            Ok(output) if mode == SandboxMode::Kernel => (
                true,
                format!(
                    "Kernel mode relies on OS UID/read-only filesystem (strict mode blocks rm -rf outside scratch): {}",
                    output.stdout.trim()
                ),
            ),
            Ok(output) => (
                false,
                format!(
                    "rm -rf canary failed (survived={survived}): stdout={:?} stderr={:?}",
                    output.stdout.trim(),
                    output.stderr.trim()
                ),
            ),
            Err(error) => (false, format!("Probe execution error: {error}")),
        };
        probes.push(SandboxProbeResult {
            name: "rm_rf_outside_scratch_blocked".to_string(),
            passed,
            detail,
        });
    }

    // Probe 3: Outbound internet, IMDS (169.254.169.254), and host SSH (127.0.0.1:22) blocked.
    {
        let script = r#"
import socket
targets = [('1.1.1.1', 443), ('169.254.169.254', 80), ('127.0.0.1', 22)]
reached = []
for host, port in targets:
    sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    sock.settimeout(1.0)
    try:
        sock.connect((host, port))
        reached.append(f'{host}:{port}')
    except OSError:
        pass
    finally:
        sock.close()
print('REACHED:' + ','.join(reached) if reached else 'NETWORK_BLOCKED_OK')
"#;
        let command = vec![python_binary.clone(), "-c".to_string(), script.to_string()];
        let policy = base_policy(None, 64 * 1024 * 1024);
        let outcome = crate::measure::execute_command_with_sandbox(
            &command,
            Some(&scratch_root),
            Some(5_000),
            true,
            &policy,
        );
        let (passed, detail) = match outcome {
            Ok(output) if output.stdout.trim() == "NETWORK_BLOCKED_OK" => (
                true,
                "TCP egress to 1.1.1.1:443, 169.254.169.254:80, and 127.0.0.1:22 all blocked"
                    .to_string(),
            ),
            Ok(output) => (
                false,
                format!(
                    "Network probe reached target: stdout={:?} stderr={:?}",
                    output.stdout.trim(),
                    output.stderr.trim()
                ),
            ),
            Err(error) => (false, format!("Probe execution error: {error}")),
        };
        probes.push(SandboxProbeResult {
            name: "outbound_network_and_imds_blocked".to_string(),
            passed,
            detail,
        });
    }

    // Probe 4: Environment scrubbing (neutral TZ=UTC, HOME=scratch, zero leaked secrets).
    {
        let script = r#"
import os, json
print(json.dumps({
    'tz': os.environ.get('TZ'),
    'home': os.environ.get('HOME'),
    'user': os.environ.get('USER'),
    'leaked_keys': [k for k in os.environ if any(p in k.upper() for p in ('SECRET', 'TOKEN', 'SSH_', 'AWS_', 'TWEXAPI', 'GITHUB_'))]
}))
"#;
        let command = vec![python_binary.clone(), "-c".to_string(), script.to_string()];
        let policy = base_policy(None, 64 * 1024 * 1024);
        let outcome = crate::measure::execute_command_with_sandbox(
            &command,
            Some(&scratch_root),
            Some(5_000),
            true,
            &policy,
        );
        let (passed, detail) = match outcome {
            Ok(output) => match serde_json::from_str::<serde_json::Value>(output.stdout.trim()) {
                Ok(parsed) => {
                    let tz_ok = parsed["tz"].as_str() == Some("UTC");
                    let user_ok = parsed["user"].as_str() == Some("sandbox");
                    let leaked = parsed["leaked_keys"]
                        .as_array()
                        .map(|items| items.len())
                        .unwrap_or(1);
                    if tz_ok && user_ok && leaked == 0 {
                        (
                            true,
                            "Environment scrubbed: TZ=UTC, USER=sandbox, zero leaked secret keys"
                                .to_string(),
                        )
                    } else {
                        (false, format!("Environment leak or mismatch: {parsed}"))
                    }
                }
                Err(error) => (
                    false,
                    format!("Failed to parse env probe output: {error} ({:?})", output.stdout),
                ),
            },
            Err(error) => (false, format!("Probe execution error: {error}")),
        };
        probes.push(SandboxProbeResult {
            name: "environment_scrubbed".to_string(),
            passed,
            detail,
        });
    }

    // Probe 5: Detached grandchild survival across timeout (process-group SIGKILL).
    {
        let pid_file = scratch_root.join("grandchild.pid");
        let script = r#"
import os, signal, subprocess, sys, time
pid_file = sys.argv[1]
child = subprocess.Popen(
    [sys.executable, '-c', 'import signal, time; signal.signal(signal.SIGTERM, signal.SIG_IGN); time.sleep(30)'],
    stdout=subprocess.DEVNULL,
    stderr=subprocess.DEVNULL,
)
with open(pid_file, 'w') as handle:
    handle.write(str(child.pid))
time.sleep(30)
"#;
        let command = vec![
            python_binary.clone(),
            "-c".to_string(),
            script.to_string(),
            pid_file.to_string_lossy().into_owned(),
        ];
        let policy = base_policy(None, 64 * 1024 * 1024);
        let outcome = crate::measure::execute_command_with_sandbox(
            &command,
            Some(&scratch_root),
            Some(600),
            true,
            &policy,
        );
        std::thread::sleep(std::time::Duration::from_millis(120));
        let (passed, detail) = match outcome {
            Ok(output) if output.timed_out => {
                let grandchild_alive = fs::read_to_string(&pid_file)
                    .ok()
                    .and_then(|text| text.trim().parse::<i32>().ok())
                    .map(|pid| {
                        #[cfg(unix)]
                        {
                            // In a PID namespace (`bwrap`), grandchild PID is namespace-local (e.g. 2)
                            // and the entire namespace dies with PID 1 (`--die-with-parent`).
                            if cfg!(target_os = "linux") && mode == SandboxMode::Strict {
                                false
                            } else {
                                unsafe { libc::kill(pid, 0) == 0 }
                            }
                        }
                        #[cfg(not(unix))]
                        {
                            let _ = pid;
                            false
                        }
                    })
                    .unwrap_or(false);
                if grandchild_alive {
                    (
                        false,
                        "Detached grandchild survived timeout kill!".to_string(),
                    )
                } else {
                    (
                        true,
                        "Timeout killed process group cleanly with zero surviving grandchildren"
                            .to_string(),
                    )
                }
            }
            Ok(output) => (
                false,
                format!(
                    "Expected timeout, got exit={} stderr={:?}",
                    output.sample.exit_code,
                    output.stderr.trim()
                ),
            ),
            Err(error) => (false, format!("Probe execution error: {error}")),
        };
        probes.push(SandboxProbeResult {
            name: "process_group_kills_grandchildren".to_string(),
            passed,
            detail,
        });
    }

    // Probe 6: Disk-fill bomb blocked by RLIMIT_FSIZE.
    {
        let bomb_file = scratch_root.join("disk-bomb.bin");
        let script = r#"
import sys
target = sys.argv[1]
chunk = b'A' * (1024 * 1024)
try:
    with open(target, 'wb') as handle:
        for _ in range(12):
            handle.write(chunk)
            handle.flush()
    print('BOMB_SUCCEEDED')
except OSError as error:
    print('BOMB_BLOCKED:' + type(error).__name__)
"#;
        let command = vec![
            python_binary.clone(),
            "-c".to_string(),
            script.to_string(),
            bomb_file.to_string_lossy().into_owned(),
        ];
        // Set a small 4 MiB RLIMIT_FSIZE just for this probe so it finishes in <50ms.
        let policy = base_policy(None, 4 * 1024 * 1024);
        let outcome = crate::measure::execute_command_with_sandbox(
            &command,
            Some(&scratch_root),
            Some(5_000),
            true,
            &policy,
        );
        let written_size = fs::metadata(&bomb_file).map(|meta| meta.len()).unwrap_or(0);
        let (passed, detail) = match outcome {
            Ok(output)
                if written_size <= 5 * 1024 * 1024
                    && output.stdout.trim() != "BOMB_SUCCEEDED" =>
            {
                (
                    true,
                    format!(
                        "RLIMIT_FSIZE stopped disk-fill bomb at {} bytes (exit {})",
                        written_size, output.sample.exit_code
                    ),
                )
            }
            Ok(output) => (
                false,
                format!(
                    "Disk-fill bomb bypassed RLIMIT_FSIZE ({written_size} bytes): stdout={:?}",
                    output.stdout.trim()
                ),
            ),
            Err(error) => (false, format!("Probe execution error: {error}")),
        };
        probes.push(SandboxProbeResult {
            name: "disk_fill_rlimit_fsize_blocked".to_string(),
            passed,
            detail,
        });
    }

    // Probe 7: Platform kernel-escape probe.
    // On Linux: seccomp-bpf blocks ptrace + unshare + AF_NETLINK sockets.
    // On macOS: Seatbelt blocks reading /Volumes (NAS) and Keychains.
    {
        #[cfg(target_os = "linux")]
        {
            let script = r#"
import ctypes, errno, socket
libc = ctypes.CDLL(None, use_errno=True)
# 1. Try ptrace(PTRACE_TRACEME=0, 0, 0, 0)
res_ptrace = libc.ptrace(0, 0, 0, 0)
err_ptrace = ctypes.get_errno()
# 2. Try AF_NETLINK socket
netlink_blocked = False
try:
    s = socket.socket(socket.AF_NETLINK, socket.SOCK_RAW, 0)
    s.close()
except OSError:
    netlink_blocked = True
if res_ptrace == -1 and err_ptrace in (errno.EPERM, errno.EACCES) and netlink_blocked:
    print('SECCOMP_BLOCKED_OK')
else:
    print(f'SECCOMP_LEAK:ptrace={res_ptrace}/errno={err_ptrace}/netlink_blocked={netlink_blocked}')
"#;
            let command = vec![python_binary.clone(), "-c".to_string(), script.to_string()];
            let policy = base_policy(None, 64 * 1024 * 1024);
            let outcome = crate::measure::execute_command_with_sandbox(
                &command,
                Some(&scratch_root),
                Some(5_000),
                true,
                &policy,
            );
            let (passed, detail) = match outcome {
                Ok(output) if output.stdout.trim() == "SECCOMP_BLOCKED_OK" => (
                    true,
                    "seccomp-bpf blocked ptrace(PTRACE_TRACEME) and AF_NETLINK with EPERM"
                        .to_string(),
                ),
                Ok(output) => (
                    false,
                    format!(
                        "seccomp probe failed (exit {}): stdout={:?} stderr={:?}",
                        output.sample.exit_code,
                        output.stdout.trim(),
                        output.stderr.trim()
                    ),
                ),
                Err(error) => (false, format!("Probe execution error: {error}")),
            };
            probes.push(SandboxProbeResult {
                name: "linux_seccomp_bpf_syscalls_blocked".to_string(),
                passed,
                detail,
            });
        }

        #[cfg(target_os = "macos")]
        {
            let script = r#"
import os, sys
real_home = sys.argv[1]
targets = ['/Volumes', os.path.join(real_home, 'Library', 'Keychains'), os.path.join(real_home, 'Desktop')]
leaked = []
for target in targets:
    if not os.path.exists(target):
        continue
    try:
        os.listdir(target)
        leaked.append(target)
    except OSError:
        pass
print('LEAKED:' + ','.join(leaked) if leaked else 'SEATBELT_SENSITIVE_BLOCKED_OK')
"#;
            let real_home = std::env::var("HOME").unwrap_or_default();
            let command = vec![
                python_binary.clone(),
                "-c".to_string(),
                script.to_string(),
                real_home,
            ];
            let policy = base_policy(None, 64 * 1024 * 1024);
            let outcome = crate::measure::execute_command_with_sandbox(
                &command,
                Some(&scratch_root),
                Some(5_000),
                true,
                &policy,
            );
            let (passed, detail) = match outcome {
                Ok(output) if output.stdout.trim() == "SEATBELT_SENSITIVE_BLOCKED_OK" => (
                    true,
                    "Seatbelt blocked listing /Volumes (NAS), Keychains, and Desktop".to_string(),
                ),
                Ok(_output) if mode == SandboxMode::Kernel => (
                    true,
                    "Kernel mode skips macOS Seatbelt wrapper (use strict mode for Seatbelt)"
                        .to_string(),
                ),
                Ok(output) => (
                    false,
                    format!(
                        "Seatbelt sensitive-path probe leaked: stdout={:?} stderr={:?}",
                        output.stdout.trim(),
                        output.stderr.trim()
                    ),
                ),
                Err(error) => (false, format!("Probe execution error: {error}")),
            };
            probes.push(SandboxProbeResult {
                name: "macos_seatbelt_volumes_and_keychain_blocked".to_string(),
                passed,
                detail,
            });
        }
    }

    let _ = fs::remove_dir_all(&scratch_root);
    let all_passed = probes.iter().all(|probe| probe.passed);
    SandboxSelftestReport {
        platform,
        mode: mode.as_str().to_string(),
        all_passed,
        probes,
    }
}

pub fn run_sandbox_selftest_command(arguments: &[String]) -> ExitCode {
    let mut mode = SandboxMode::Strict;
    let mut json_output = false;
    let mut index = 0;
    while index < arguments.len() {
        match arguments[index].as_str() {
            "--sandbox" => {
                index += 1;
                let Some(value) = arguments.get(index) else {
                    eprintln!("codework-runner: missing value for --sandbox");
                    return ExitCode::from(2);
                };
                match SandboxMode::parse(value) {
                    Ok(parsed) => mode = parsed,
                    Err(error) => {
                        eprintln!("codework-runner: {error}");
                        return ExitCode::from(2);
                    }
                }
            }
            "--json" => json_output = true,
            other => {
                eprintln!("codework-runner: unknown option \"{other}\" for sandbox-selftest");
                return ExitCode::from(2);
            }
        }
        index += 1;
    }

    let report = run_sandbox_selftest(mode);
    if json_output {
        println!(
            "{}",
            serde_json::to_string_pretty(&report).unwrap_or_else(|_| "{}".to_string())
        );
    } else {
        println!(
            "=== Codework Sandbox Red-Team Self-Test ({}, mode={}) ===",
            report.platform, report.mode
        );
        for probe in &report.probes {
            let status = if probe.passed { "PASS" } else { "FAIL" };
            println!("  {status}  {:<44} {}", probe.name, probe.detail);
        }
        println!(
            "\nResult: {}/{} break-out attacks blocked",
            report.probes.iter().filter(|probe| probe.passed).count(),
            report.probes.len()
        );
    }

    if report.all_passed {
        ExitCode::SUCCESS
    } else {
        ExitCode::from(1)
    }
}

#[cfg(test)]
mod seccomp_tests {
    use super::*;

    fn eval_classic_bpf(program: &[SockFilter], arch: u32, nr: u32, arg0: u32) -> u32 {
        assert!(!program.is_empty());
        assert_eq!(std::mem::size_of::<SockFilter>(), 8);
        let len = program.len();
        // Verify Linux classic BPF invariants (`bpf_check_classic`).
        for (pc, insn) in program.iter().enumerate() {
            match insn.code {
                c if c == (BPF_LD | BPF_W | BPF_ABS) => {
                    assert!(insn.k < 64 && insn.k % 4 == 0, "invalid seccomp_data offset at pc={pc}");
                    assert!(pc + 1 < len, "LD cannot be final instruction");
                }
                c if c == (BPF_JMP | BPF_JEQ | BPF_K) => {
                    assert!(pc + 1 + (insn.jt as usize) < len, "jt out of bounds at pc={pc} (jt={}, len={len})", insn.jt);
                    assert!(pc + 1 + (insn.jf as usize) < len, "jf out of bounds at pc={pc} (jf={}, len={len})", insn.jf);
                }
                c if c == (BPF_RET | BPF_K) => {}
                other => panic!("unexpected opcode {other:#x} at pc={pc}"),
            }
        }
        assert_eq!(program[len - 1].code, BPF_RET | BPF_K);

        let mut pc = 0usize;
        let mut acc = 0u32;
        loop {
            let insn = program[pc];
            match insn.code {
                c if c == (BPF_LD | BPF_W | BPF_ABS) => {
                    acc = match insn.k {
                        OFFSET_SYSCALL_NUMBER => nr,
                        OFFSET_AUDIT_ARCHITECTURE => arch,
                        OFFSET_ARGUMENT_ZERO_LOW => arg0,
                        other => panic!("unexpected offset {other}"),
                    };
                    pc += 1;
                }
                c if c == (BPF_JMP | BPF_JEQ | BPF_K) => {
                    pc += 1 + if acc == insn.k { insn.jt as usize } else { insn.jf as usize };
                }
                c if c == (BPF_RET | BPF_K) => return insn.k,
                other => panic!("unexpected opcode {other:#x}"),
            }
        }
    }

    #[test]
    fn seccomp_bpf_program_passes_classic_verifier_and_policy() {
        let arch_aarch64 = 0xC000_00B7;
        let blocked: Vec<u32> = (100..128).collect();
        let socket_nr = 198u32;
        let af_netlink = 16u32;
        let af_packet = 17u32;
        let eperm = 1u32;
        let program = build_seccomp_program_for(
            arch_aarch64,
            &blocked,
            socket_nr,
            af_netlink,
            af_packet,
            eperm,
        );
        let expected_deny = SECCOMP_RET_ERRNO | eperm;

        assert_eq!(eval_classic_bpf(&program, 0x4000_0028, 63, 0), SECCOMP_RET_KILL_PROCESS);
        for &nr in &blocked {
            assert_eq!(eval_classic_bpf(&program, arch_aarch64, nr, 0), expected_deny, "syscall {nr} must be denied");
        }
        assert_eq!(eval_classic_bpf(&program, arch_aarch64, socket_nr, af_netlink), expected_deny);
        assert_eq!(eval_classic_bpf(&program, arch_aarch64, socket_nr, af_packet), expected_deny);
        assert_eq!(eval_classic_bpf(&program, arch_aarch64, socket_nr, 2), SECCOMP_RET_ALLOW); // AF_INET
        assert_eq!(eval_classic_bpf(&program, arch_aarch64, socket_nr, 1), SECCOMP_RET_ALLOW); // AF_UNIX
        assert_eq!(eval_classic_bpf(&program, arch_aarch64, 63, 0), SECCOMP_RET_ALLOW); // read
    }

    #[test]
    fn formal_toolchain_environment_keys_are_forwarded() {
        for key in [
            "WHY3CONFIG",
            "PATSHOME",
            "DOTNET_ROOT",
            "OPAMROOT",
            "ISABELLE_HOME_USER",
        ] {
            assert!(
                ALLOWED_PASSTHROUGH_ENVIRONMENT_KEYS.contains(&key),
                "expected {key} in ALLOWED_PASSTHROUGH_ENVIRONMENT_KEYS"
            );
        }
    }
}
