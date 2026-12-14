//! Canonical v1 report generation, pure-Rust SHA-256, UUIDv4, source metrics,
//! and host hardware detection for codework.

use crate::measure::quantile;
use serde::Serialize;
#[cfg(unix)]
use std::ffi::CStr;
use std::fmt::Write as _;
use std::fs::{self, File};
use std::io::Read;
use std::path::{Path, PathBuf};
use std::sync::atomic::{AtomicU64, Ordering};
use std::time::{SystemTime, UNIX_EPOCH};

pub const RUNNER_VERSION: &str = "codework-runner/0.1.0";

// Pure-Rust FIPS 180-4 SHA-256 (zero external crate dependencies).

const SHA256_INITIAL: [u32; 8] = [
    0x6a09_e667,
    0xbb67_ae85,
    0x3c6e_f372,
    0xa54f_f53a,
    0x510e_527f,
    0x9b05_688c,
    0x1f83_d9ab,
    0x5be0_cd19,
];

const SHA256_ROUND_CONSTANTS: [u32; 64] = [
    0x428a_2f98, 0x7137_4491, 0xb5c0_fbcf, 0xe9b5_dba5, 0x3956_c25b, 0x59f1_11f1, 0x923f_82a4,
    0xab1c_5ed5, 0xd807_aa98, 0x1283_5b01, 0x2431_85be, 0x550c_7dc3, 0x72be_5d74, 0x80de_b1fe,
    0x9bdc_06a7, 0xc19b_f174, 0xe49b_69c1, 0xefbe_4786, 0x0fc1_9dc6, 0x240c_a1cc, 0x2de9_2c6f,
    0x4a74_84aa, 0x5cb0_a9dc, 0x76f9_88da, 0x983e_5152, 0xa831_c66d, 0xb003_27c8, 0xbf59_7fc7,
    0xc6e0_0bf3, 0xd5a7_9147, 0x06ca_6351, 0x1429_2967, 0x27b7_0a85, 0x2e1b_2138, 0x4d2c_6dfc,
    0x5338_0d13, 0x650a_7354, 0x766a_0abb, 0x81c2_c92e, 0x9272_2c85, 0xa2bf_e8a1, 0xa81a_664b,
    0xc24b_8b70, 0xc76c_51a3, 0xd192_e819, 0xd699_0624, 0xf40e_3585, 0x106a_a070, 0x19a4_c116,
    0x1e37_6c08, 0x2748_774c, 0x34b0_bcb5, 0x391c_0cb3, 0x4ed8_aa4a, 0x5b9c_ca4f, 0x682e_6ff3,
    0x748f_82ee, 0x78a5_636f, 0x84c8_7814, 0x8cc7_0208, 0x90be_fffa, 0xa450_6ceb, 0xbef9_a3f7,
    0xc671_78f2,
];

pub struct Sha256 {
    state: [u32; 8],
    buffer: [u8; 64],
    buffer_length: usize,
    total_bytes: u64,
}

impl Sha256 {
    pub fn new() -> Self {
        Self {
            state: SHA256_INITIAL,
            buffer: [0u8; 64],
            buffer_length: 0,
            total_bytes: 0,
        }
    }

    pub fn update(&mut self, mut input: &[u8]) {
        self.total_bytes = self.total_bytes.wrapping_add(input.len() as u64);
        if self.buffer_length > 0 {
            let take = (64 - self.buffer_length).min(input.len());
            self.buffer[self.buffer_length..self.buffer_length + take]
                .copy_from_slice(&input[..take]);
            self.buffer_length += take;
            input = &input[take..];
            if self.buffer_length == 64 {
                let block = self.buffer;
                self.compress(&block);
                self.buffer_length = 0;
            }
        }
        while input.len() >= 64 {
            let mut block = [0u8; 64];
            block.copy_from_slice(&input[..64]);
            self.compress(&block);
            input = &input[64..];
        }
        if !input.is_empty() {
            self.buffer[..input.len()].copy_from_slice(input);
            self.buffer_length = input.len();
        }
    }

    fn compress(&mut self, block: &[u8; 64]) {
        let mut schedule = [0u32; 64];
        for (index, slot) in schedule[..16].iter_mut().enumerate() {
            let offset = index * 4;
            *slot = u32::from_be_bytes([
                block[offset],
                block[offset + 1],
                block[offset + 2],
                block[offset + 3],
            ]);
        }
        for index in 16..64 {
            let s0 = schedule[index - 15].rotate_right(7)
                ^ schedule[index - 15].rotate_right(18)
                ^ (schedule[index - 15] >> 3);
            let s1 = schedule[index - 2].rotate_right(17)
                ^ schedule[index - 2].rotate_right(19)
                ^ (schedule[index - 2] >> 10);
            schedule[index] = schedule[index - 16]
                .wrapping_add(s0)
                .wrapping_add(schedule[index - 7])
                .wrapping_add(s1);
        }

        let [mut a, mut b, mut c, mut d, mut e, mut f, mut g, mut h] = self.state;
        for index in 0..64 {
            let sigma1 = e.rotate_right(6) ^ e.rotate_right(11) ^ e.rotate_right(25);
            let choice = (e & f) ^ ((!e) & g);
            let temp1 = h
                .wrapping_add(sigma1)
                .wrapping_add(choice)
                .wrapping_add(SHA256_ROUND_CONSTANTS[index])
                .wrapping_add(schedule[index]);
            let sigma0 = a.rotate_right(2) ^ a.rotate_right(13) ^ a.rotate_right(22);
            let majority = (a & b) ^ (a & c) ^ (b & c);
            let temp2 = sigma0.wrapping_add(majority);

            h = g;
            g = f;
            f = e;
            e = d.wrapping_add(temp1);
            d = c;
            c = b;
            b = a;
            a = temp1.wrapping_add(temp2);
        }

        let additions = [a, b, c, d, e, f, g, h];
        for (slot, delta) in self.state.iter_mut().zip(additions) {
            *slot = slot.wrapping_add(delta);
        }
    }

    pub fn finalize_hex(mut self) -> String {
        let total_bits = self.total_bytes.wrapping_mul(8);
        self.update(&[0x80]);
        let padding_length = if self.buffer_length <= 56 {
            56 - self.buffer_length
        } else {
            120 - self.buffer_length
        };
        let zeros = [0u8; 64];
        let mut remaining = padding_length;
        while remaining > 0 {
            let chunk = remaining.min(zeros.len());
            self.update(&zeros[..chunk]);
            remaining -= chunk;
        }
        self.update(&total_bits.to_be_bytes());

        let mut hex = String::with_capacity(64);
        for word in self.state {
            let _ = write!(hex, "{word:08x}");
        }
        hex
    }
}

pub fn sha256_bytes(bytes: &[u8]) -> String {
    let mut hasher = Sha256::new();
    hasher.update(bytes);
    hasher.finalize_hex()
}

pub fn compute_source_hash(
    unique_source_files: &[PathBuf],
    build_command: &[String],
    run_command: &[String],
) -> Result<String, String> {
    #[derive(Serialize)]
    struct CommandSignature<'a> {
        build: &'a [String],
        run: &'a [String],
    }

    let mut sorted = unique_source_files.to_vec();
    sorted.sort_by(|left, right| left.to_string_lossy().cmp(&right.to_string_lossy()));

    let mut hasher = Sha256::new();
    for path in &sorted {
        let basename = path
            .file_name()
            .and_then(|name| name.to_str())
            .unwrap_or_default();
        let bytes = fs::read(path)
            .map_err(|error| format!("failed to read {}: {error}", path.display()))?;
        hasher.update(basename.as_bytes());
        hasher.update(&[0u8]);
        hasher.update(&bytes);
        hasher.update(&[0u8]);
    }
    let commands_json = serde_json::to_string(&CommandSignature {
        build: build_command,
        run: run_command,
    })
    .unwrap_or_default();
    hasher.update(commands_json.as_bytes());
    Ok(hasher.finalize_hex())
}

// Pure-Rust UUIDv4 via /dev/urandom and ISO-8601 UTC timestamps.

pub fn generate_uuid_v4() -> String {
    static FALLBACK_COUNTER: AtomicU64 = AtomicU64::new(1);
    let mut bytes = [0u8; 16];
    let filled_from_system = File::open("/dev/urandom")
        .and_then(|mut file| file.read_exact(&mut bytes))
        .is_ok();
    if !filled_from_system {
        let nanos = SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .unwrap_or_default()
            .as_nanos();
        let sequence = FALLBACK_COUNTER.fetch_add(1, Ordering::Relaxed);
        let mut hasher = Sha256::new();
        hasher.update(&nanos.to_le_bytes());
        hasher.update(&std::process::id().to_le_bytes());
        hasher.update(&sequence.to_le_bytes());
        let hex = hasher.finalize_hex();
        for (index, slot) in bytes.iter_mut().enumerate() {
            let offset = index * 2;
            *slot = u8::from_str_radix(&hex[offset..offset + 2], 16).unwrap_or(0);
        }
    }
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;
    format!(
        "{:02x}{:02x}{:02x}{:02x}-{:02x}{:02x}-{:02x}{:02x}-{:02x}{:02x}-{:02x}{:02x}{:02x}{:02x}{:02x}{:02x}",
        bytes[0],
        bytes[1],
        bytes[2],
        bytes[3],
        bytes[4],
        bytes[5],
        bytes[6],
        bytes[7],
        bytes[8],
        bytes[9],
        bytes[10],
        bytes[11],
        bytes[12],
        bytes[13],
        bytes[14],
        bytes[15]
    )
}

pub fn current_utc_timestamp() -> String {
    let duration = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .unwrap_or_default();
    let total_seconds = duration.as_secs();
    let milliseconds = duration.subsec_millis();
    let days = (total_seconds / 86_400) as i64;
    let seconds_in_day = total_seconds % 86_400;
    let hour = seconds_in_day / 3_600;
    let minute = (seconds_in_day % 3_600) / 60;
    let second = seconds_in_day % 60;

    // Howard Hinnant civil-from-days algorithm.
    let shifted = days + 719_468;
    let era = shifted.div_euclid(146_097);
    let day_of_era = shifted.rem_euclid(146_097) as u64;
    let year_of_era =
        (day_of_era - day_of_era / 1_460 + day_of_era / 36_524 - day_of_era / 146_096) / 365;
    let mut year = year_of_era as i64 + era * 400;
    let day_of_year = day_of_era - (365 * year_of_era + year_of_era / 4 - year_of_era / 100);
    let month_prime = (5 * day_of_year + 2) / 153;
    let day = day_of_year - (153 * month_prime + 2) / 5 + 1;
    let month = if month_prime < 10 {
        month_prime + 3
    } else {
        month_prime - 9
    };
    if month <= 2 {
        year += 1;
    }

    format!("{year:04}-{month:02}-{day:02}T{hour:02}:{minute:02}:{second:02}.{milliseconds:03}Z")
}

// Source metrics, timing statistics, and stderr compute timer parsing.

#[derive(Debug, Clone, Default)]
pub struct SourceMetrics {
    pub bytes: usize,
    pub non_empty_lines: usize,
}

pub fn measure_source(paths: &[PathBuf]) -> SourceMetrics {
    let mut bytes = 0usize;
    let mut non_empty_lines = 0usize;
    for path in paths {
        let Ok(content) = fs::read_to_string(path) else {
            continue;
        };
        bytes += content.len();
        non_empty_lines += content
            .split('\n')
            .filter(|line| !line.trim().is_empty())
            .count();
    }
    SourceMetrics {
        bytes,
        non_empty_lines,
    }
}

#[derive(Debug, Clone)]
pub struct TimingSummary {
    pub median_microseconds: u64,
    pub minimum_microseconds: u64,
    pub maximum_microseconds: u64,
    pub mean_microseconds: u64,
    pub standard_deviation_microseconds: u64,
    pub sample_microseconds: Vec<u64>,
}

pub fn summarize_timings(samples_microseconds: &[u64]) -> TimingSummary {
    let mut sorted = samples_microseconds.to_vec();
    sorted.sort_unstable();
    if sorted.is_empty() {
        return TimingSummary {
            median_microseconds: 0,
            minimum_microseconds: 0,
            maximum_microseconds: 0,
            mean_microseconds: 0,
            standard_deviation_microseconds: 0,
            sample_microseconds: Vec::new(),
        };
    }

    let values_f64: Vec<f64> = sorted.iter().map(|&value| value as f64).collect();
    let count = values_f64.len() as f64;
    let mean = values_f64.iter().sum::<f64>() / count;
    let variance = values_f64
        .iter()
        .map(|value| (value - mean).powi(2))
        .sum::<f64>()
        / count;

    TimingSummary {
        median_microseconds: quantile(&values_f64, 0.5).round() as u64,
        minimum_microseconds: sorted[0],
        maximum_microseconds: *sorted.last().unwrap(),
        mean_microseconds: mean.round() as u64,
        standard_deviation_microseconds: variance.sqrt().round() as u64,
        sample_microseconds: sorted,
    }
}

pub fn extract_compute_microseconds(stderr: &str) -> Option<u64> {
    let marker = "CODEWORK_COMPUTE_US=";
    let start = stderr.find(marker)? + marker.len();
    let digits: String = stderr[start..]
        .chars()
        .take_while(char::is_ascii_digit)
        .collect();
    if digits.is_empty() {
        None
    } else {
        digits.parse().ok()
    }
}

// Host hardware detection.

fn slugify(value: &str) -> String {
    let mut output = String::with_capacity(value.len());
    let mut previous_dash = true;
    for character in value.chars() {
        if character.is_ascii_alphanumeric() {
            output.push(character.to_ascii_lowercase());
            previous_dash = false;
        } else if !previous_dash {
            output.push('-');
            previous_dash = true;
        }
    }
    output.trim_end_matches('-').to_string()
}

#[cfg(unix)]
fn kernel_release() -> String {
    let mut utsname: libc::utsname = unsafe { std::mem::zeroed() };
    if unsafe { libc::uname(&mut utsname) } != 0 {
        return String::new();
    }
    unsafe { CStr::from_ptr(utsname.release.as_ptr()) }
        .to_string_lossy()
        .into_owned()
}

#[cfg(not(unix))]
fn kernel_release() -> String {
    std::env::consts::OS.to_string()
}

#[cfg(target_os = "macos")]
fn sysctl_string(name: &CStr) -> Option<String> {
    let mut size: libc::size_t = 0;
    if unsafe {
        libc::sysctlbyname(
            name.as_ptr(),
            std::ptr::null_mut(),
            &mut size,
            std::ptr::null_mut(),
            0,
        )
    } != 0
        || size == 0
    {
        return None;
    }
    let mut buffer = vec![0u8; size];
    if unsafe {
        libc::sysctlbyname(
            name.as_ptr(),
            buffer.as_mut_ptr().cast(),
            &mut size,
            std::ptr::null_mut(),
            0,
        )
    } != 0
    {
        return None;
    }
    while buffer.last() == Some(&0) {
        buffer.pop();
    }
    let text = String::from_utf8_lossy(&buffer).trim().to_string();
    (!text.is_empty()).then_some(text)
}

#[cfg(target_os = "macos")]
fn detect_processor_and_memory() -> (Option<String>, u64) {
    let processor = sysctl_string(c"machdep.cpu.brand_string");
    let mut memory_bytes: u64 = 0;
    let mut size = std::mem::size_of::<u64>();
    let ok = unsafe {
        libc::sysctlbyname(
            c"hw.memsize".as_ptr(),
            (&mut memory_bytes as *mut u64).cast(),
            &mut size,
            std::ptr::null_mut(),
            0,
        )
    } == 0;
    let memory_gigabytes = if ok {
        ((memory_bytes as f64) / (1024.0 * 1024.0 * 1024.0)).round() as u64
    } else {
        0
    };
    (processor, memory_gigabytes)
}

#[cfg(all(unix, not(target_os = "macos")))]
fn detect_processor_and_memory() -> (Option<String>, u64) {
    let processor = fs::read_to_string("/proc/cpuinfo").ok().and_then(|text| {
        text.lines().find_map(|line| {
            let (key, value) = line.split_once(':')?;
            (key.trim() == "model name").then(|| value.trim().to_string())
        })
    });
    let pages = unsafe { libc::sysconf(libc::_SC_PHYS_PAGES) };
    let page_size = unsafe { libc::sysconf(libc::_SC_PAGE_SIZE) };
    let memory_gigabytes = if pages > 0 && page_size > 0 {
        let total = (pages as f64) * (page_size as f64);
        (total / (1024.0 * 1024.0 * 1024.0)).round() as u64
    } else {
        0
    };
    (processor, memory_gigabytes)
}

#[cfg(not(unix))]
fn detect_processor_and_memory() -> (Option<String>, u64) {
    let processor = std::env::var("PROCESSOR_IDENTIFIER")
        .ok()
        .filter(|value| !value.trim().is_empty());
    (processor, 0)
}

pub fn detect_machine_report() -> MachineReport {
    let operating_system = match std::env::consts::OS {
        "macos" => "darwin",
        other => other,
    }
    .to_string();
    let architecture = match std::env::consts::ARCH {
        "aarch64" => "arm64",
        "x86_64" => "x64",
        other => other,
    }
    .to_string();

    let (detected_processor, memory_gigabytes) = detect_processor_and_memory();
    let processor =
        detected_processor.unwrap_or_else(|| format!("{operating_system}-{architecture}"));
    let core_count = std::thread::available_parallelism()
        .map(usize::from)
        .unwrap_or(1);

    let slug = std::env::var("CODEWORK_MACHINE_SLUG")
        .ok()
        .filter(|value| !value.trim().is_empty())
        .unwrap_or_else(|| slugify(&processor));
    let label = std::env::var("CODEWORK_MACHINE_LABEL")
        .ok()
        .filter(|value| !value.trim().is_empty())
        .unwrap_or_else(|| processor.clone());

    MachineReport {
        slug,
        label,
        processor,
        architecture,
        operating_system,
        operating_system_version: kernel_release(),
        memory_gigabytes,
        core_count,
    }
}

// Canonical snake_case v1 JSON structures.

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize)]
#[serde(rename_all = "snake_case")]
pub enum ResultStatus {
    Pass,
    BuildError,
    RuntimeError,
    OutputMismatch,
    ToolchainMissing,
    MissingImplementation,
}

#[derive(Debug, Clone, Serialize)]
pub struct MachineReport {
    pub slug: String,
    pub label: String,
    pub processor: String,
    pub architecture: String,
    pub operating_system: String,
    pub operating_system_version: String,
    pub memory_gigabytes: u64,
    pub core_count: usize,
}

#[derive(Debug, Clone, Serialize)]
pub struct CreationTimestamp {
    pub timestamp: String,
}

#[derive(Debug, Clone, Serialize)]
pub struct SuiteRunReport {
    pub id: String,
    pub profile: String,
    pub runs: usize,
    pub iterations: usize,
    pub runner_version: String,
    pub creation: CreationTimestamp,
}

#[derive(Debug, Clone, Serialize)]
pub struct CanonicalResult {
    pub language: String,
    pub configuration: String,
    pub configuration_label: Option<String>,
    pub benchmark: String,
    pub status: ResultStatus,
    pub toolchain_version: Option<String>,
    pub build_microseconds: Option<u64>,
    pub binary_bytes: Option<u64>,
    pub median_microseconds: Option<u64>,
    pub minimum_microseconds: Option<u64>,
    pub maximum_microseconds: Option<u64>,
    pub mean_microseconds: Option<u64>,
    pub standard_deviation_microseconds: Option<u64>,
    pub sample_microseconds: Vec<u64>,
    pub compute_microseconds: Option<u64>,
    pub peak_memory_kilobytes: Option<i64>,
    pub source_lines: Option<usize>,
    pub source_bytes: Option<usize>,
    pub harness_lines: Option<usize>,
    pub harness_bytes: Option<usize>,
    pub source_hash: Option<String>,
    pub spec_hash: Option<String>,
    pub error_message: Option<String>,
}

#[derive(Debug, Clone, Serialize)]
pub struct CanonicalReport {
    pub schema_version: u32,
    pub machine: MachineReport,
    pub suite_run: SuiteRunReport,
    pub results: Vec<CanonicalResult>,
}

pub fn build_canonical_report(
    profile: &str,
    runs: usize,
    iterations: usize,
    results: Vec<CanonicalResult>,
) -> CanonicalReport {
    CanonicalReport {
        schema_version: 1,
        machine: detect_machine_report(),
        suite_run: SuiteRunReport {
            id: generate_uuid_v4(),
            profile: profile.to_string(),
            runs,
            iterations,
            runner_version: RUNNER_VERSION.to_string(),
            creation: CreationTimestamp {
                timestamp: current_utc_timestamp(),
            },
        },
        results,
    }
}

pub fn write_canonical_report(output_path: &Path, report: &CanonicalReport) -> Result<(), String> {
    if let Some(parent) = output_path.parent()
        && !parent.as_os_str().is_empty()
    {
        fs::create_dir_all(parent)
            .map_err(|error| format!("failed to create {}: {error}", parent.display()))?;
    }
    let json = serde_json::to_string_pretty(report)
        .map_err(|error| format!("failed to serialize report: {error}"))?;
    fs::write(output_path, format!("{json}\n"))
        .map_err(|error| format!("failed to write {}: {error}", output_path.display()))
}
