//! Low-overhead POSIX `fork` + `execve` + `wait4` measurement kernel.
//!
//! Times wall clock via `CLOCK_MONOTONIC_RAW`, collects kernel `rusage`
//! (user/system time, peak RSS, context switches, page faults), drains
//! stdout/stderr concurrently with a hard byte cap, isolates every child into
//! its own process group (`setpgid` + `kill(-pid, SIGKILL)`), enforces kernel
//! `setrlimit` caps, and delegates OS sandboxing to `sandbox.rs`.

use crate::sandbox::{self, ResourceLimits, SandboxPolicy};
use serde::Serialize;
#[cfg(unix)]
use std::ffi::CString;
use std::fs;
#[cfg(unix)]
use std::io::Read;
#[cfg(unix)]
use std::os::unix::io::FromRawFd;
use std::path::{Path, PathBuf};
use std::process::ExitCode;
#[cfg(unix)]
use std::sync::atomic::{AtomicBool, Ordering};
#[cfg(unix)]
use std::sync::{Arc, Condvar, Mutex};
#[cfg(unix)]
use std::thread;
#[cfg(unix)]
use std::time::Duration;

#[derive(Debug, Clone, Serialize)]
pub struct RunSample {
    pub exit_code: i32,
    pub wall_milliseconds: f64,
    pub user_milliseconds: f64,
    pub system_milliseconds: f64,
    pub peak_rss_kilobytes: i64,
    pub voluntary_context_switches: i64,
    pub involuntary_context_switches: i64,
    pub minor_page_faults: i64,
    pub major_page_faults: i64,
}

#[derive(Debug, Clone)]
pub struct ExecutionOutput {
    pub sample: RunSample,
    pub wall_microseconds: u64,
    pub timed_out: bool,
    pub stdout: String,
    pub stderr: String,
}

#[derive(Debug, Serialize)]
struct SummaryStatistics {
    runs: usize,
    median_milliseconds: f64,
    iqr_milliseconds: f64,
    #[serde(rename = "min_milliseconds")]
    minimum_milliseconds: f64,
    #[serde(rename = "max_milliseconds")]
    maximum_milliseconds: f64,
    mean_milliseconds: f64,
    peak_rss_kilobytes: i64,
    high_variance: bool,
}

#[derive(Debug, Serialize)]
struct MeasurementReport {
    engine: &'static str,
    clock: &'static str,
    platform: String,
    command: Vec<String>,
    warmup: usize,
    runs: usize,
    summary: SummaryStatistics,
    samples: Vec<RunSample>,
    stdout: Option<String>,
    stderr: Option<String>,
}

#[cfg(unix)]
struct WatchdogGuard {
    state: Arc<(Mutex<bool>, Condvar)>,
    handle: Option<thread::JoinHandle<()>>,
}

#[cfg(unix)]
impl WatchdogGuard {
    fn start(
        process_id: libc::pid_t,
        timeout_milliseconds: u64,
        timed_out: Arc<AtomicBool>,
    ) -> Self {
        let state = Arc::new((Mutex::new(false), Condvar::new()));
        let worker_state = Arc::clone(&state);
        let handle = thread::spawn(move || {
            let (lock, condition) = &*worker_state;
            let guard = lock.lock().unwrap_or_else(|error| error.into_inner());
            let duration = Duration::from_millis(timeout_milliseconds);
            let (finished, _) = condition
                .wait_timeout_while(guard, duration, |done| !*done)
                .unwrap_or_else(|error| error.into_inner());
            if !*finished {
                timed_out.store(true, Ordering::SeqCst);
                unsafe {
                    // Kill the entire process group first so forked grandchildren
                    // cannot outlive the timed-out benchmark, then fallback to pid.
                    libc::kill(-process_id, libc::SIGKILL);
                    libc::kill(process_id, libc::SIGKILL);
                }
            }
        });
        Self {
            state,
            handle: Some(handle),
        }
    }
}

#[cfg(unix)]
impl Drop for WatchdogGuard {
    fn drop(&mut self) {
        let (lock, condition) = &*self.state;
        if let Ok(mut done) = lock.lock() {
            *done = true;
            condition.notify_one();
        }
        if let Some(handle) = self.handle.take() {
            let _ = handle.join();
        }
    }
}

pub fn round_three(value: f64) -> f64 {
    (value * 1_000.0).round() / 1_000.0
}

pub fn quantile(sorted: &[f64], probability: f64) -> f64 {
    if sorted.is_empty() {
        return 0.0;
    }
    let position = ((sorted.len() - 1) as f64) * probability;
    let lower = position.floor() as usize;
    let upper = position.ceil() as usize;
    let fraction = position - (lower as f64);
    sorted[lower] * (1.0 - fraction) + sorted[upper] * fraction
}

#[cfg(unix)]
fn monotonic_raw_nanoseconds() -> u64 {
    let mut timespec = libc::timespec {
        tv_sec: 0,
        tv_nsec: 0,
    };
    let return_code = unsafe { libc::clock_gettime(libc::CLOCK_MONOTONIC_RAW, &mut timespec) };
    assert_eq!(return_code, 0, "clock_gettime(CLOCK_MONOTONIC_RAW) failed");
    (timespec.tv_sec as u64) * 1_000_000_000 + (timespec.tv_nsec as u64)
}

#[cfg(unix)]
fn timeval_to_milliseconds(timeval: libc::timeval) -> f64 {
    (timeval.tv_sec as f64) * 1_000.0 + (timeval.tv_usec as f64) / 1_000.0
}

#[cfg(unix)]
#[allow(clippy::unnecessary_cast)]
fn maximum_rss_to_kilobytes(raw: libc::c_long) -> i64 {
    // macOS reports ru_maxrss in bytes; Linux reports it in kilobytes.
    let value = raw as i64;
    #[cfg(target_os = "macos")]
    {
        value / 1024
    }
    #[cfg(not(target_os = "macos"))]
    {
        value
    }
}

#[cfg(unix)]
fn read_descriptor_to_string_capped(descriptor: libc::c_int, maximum_bytes: usize) -> String {
    let mut file = unsafe { fs::File::from_raw_fd(descriptor) };
    let mut bytes = Vec::new();
    let mut chunk = [0u8; 8192];
    let mut truncated = false;
    loop {
        match file.read(&mut chunk) {
            Ok(0) => break,
            Ok(count) => {
                if bytes.len() < maximum_bytes {
                    let keep = (maximum_bytes - bytes.len()).min(count);
                    bytes.extend_from_slice(&chunk[..keep]);
                    if keep < count {
                        truncated = true;
                    }
                } else {
                    truncated = true;
                }
            }
            Err(error) if error.kind() == std::io::ErrorKind::Interrupted => continue,
            Err(_) => break,
        }
    }
    let mut text = String::from_utf8_lossy(&bytes).into_owned();
    if truncated {
        text.push_str("\n[codework-runner: output truncated at cap]");
    }
    text
}

#[cfg(unix)]
unsafe fn apply_child_rlimits(limits: &ResourceLimits) {
    if limits.disable_core_dumps {
        let zero = libc::rlimit {
            rlim_cur: 0,
            rlim_max: 0,
        };
        let _ = unsafe { libc::setrlimit(libc::RLIMIT_CORE, &zero) };
    }
    if limits.file_size_limit_bytes > 0 {
        let fsize = libc::rlimit {
            rlim_cur: limits.file_size_limit_bytes as libc::rlim_t,
            rlim_max: limits.file_size_limit_bytes as libc::rlim_t,
        };
        let _ = unsafe { libc::setrlimit(libc::RLIMIT_FSIZE, &fsize) };
    }
    if limits.open_files_limit > 0 {
        // Respect existing hard limit so setrlimit never fails with EPERM.
        let mut current = libc::rlimit {
            rlim_cur: 0,
            rlim_max: 0,
        };
        if unsafe { libc::getrlimit(libc::RLIMIT_NOFILE, &mut current) } == 0 {
            let target = (limits.open_files_limit as libc::rlim_t).min(current.rlim_max);
            let nofile = libc::rlimit {
                rlim_cur: target,
                rlim_max: target,
            };
            let _ = unsafe { libc::setrlimit(libc::RLIMIT_NOFILE, &nofile) };
        }
    }
    if let Some(cpu_seconds) = limits.cpu_seconds_limit {
        let cpu = libc::rlimit {
            rlim_cur: cpu_seconds as libc::rlim_t,
            rlim_max: cpu_seconds as libc::rlim_t,
        };
        let _ = unsafe { libc::setrlimit(libc::RLIMIT_CPU, &cpu) };
    }
}

#[cfg(unix)]
pub fn execute_command(
    command: &[String],
    working_directory: Option<&Path>,
    timeout_milliseconds: Option<u64>,
    capture_output: bool,
) -> Result<ExecutionOutput, String> {
    let policy = SandboxPolicy::off(std::env::temp_dir());
    execute_command_with_sandbox(
        command,
        working_directory,
        timeout_milliseconds,
        capture_output,
        &policy,
    )
}

#[cfg(unix)]
pub fn execute_command_with_sandbox(
    command: &[String],
    working_directory: Option<&Path>,
    timeout_milliseconds: Option<u64>,
    capture_output: bool,
    policy: &SandboxPolicy,
) -> Result<ExecutionOutput, String> {
    if command.is_empty() {
        return Err("empty command".to_string());
    }

    #[cfg_attr(not(target_os = "linux"), allow(unused_mut))]
    let mut prepared = sandbox::prepare_execution(command, working_directory, policy)?;

    let program = CString::new(prepared.executable_path.to_string_lossy().as_ref())
        .map_err(|_| "invalid executable path containing NUL".to_string())?;
    let arguments: Vec<CString> = prepared
        .arguments
        .iter()
        .map(|part| {
            CString::new(part.as_str())
                .map_err(|_| "invalid argument string containing NUL".to_string())
        })
        .collect::<Result<_, _>>()?;
    let environment_cstrings: Option<Vec<CString>> = match &prepared.environment {
        Some(entries) => Some(
            entries
                .iter()
                .map(|entry| {
                    CString::new(entry.as_str())
                        .map_err(|_| "invalid environment string containing NUL".to_string())
                })
                .collect::<Result<Vec<_>, _>>()?,
        ),
        None => None,
    };
    let directory_cstr = match working_directory {
        Some(path) => Some(
            CString::new(path.to_string_lossy().as_ref())
                .map_err(|_| "invalid working directory containing NUL".to_string())?,
        ),
        None => None,
    };

    #[cfg(all(target_os = "linux", any(target_arch = "x86_64", target_arch = "aarch64")))]
    let seccomp_filters: Option<Vec<sandbox::SockFilter>> = prepared
        .apply_linux_seccomp_in_child
        .then(sandbox::build_linux_seccomp_program);

    let mut stdout_pipe = [-1 as libc::c_int; 2];
    let mut stderr_pipe = [-1 as libc::c_int; 2];
    if capture_output {
        if unsafe { libc::pipe(stdout_pipe.as_mut_ptr()) } != 0 {
            return Err("failed to create stdout pipe".to_string());
        }
        if unsafe { libc::pipe(stderr_pipe.as_mut_ptr()) } != 0 {
            unsafe {
                libc::close(stdout_pipe[0]);
                libc::close(stdout_pipe[1]);
            }
            return Err("failed to create stderr pipe".to_string());
        }
    }

    let mut argument_pointers: Vec<*const libc::c_char> =
        arguments.iter().map(|value| value.as_ptr()).collect();
    argument_pointers.push(std::ptr::null());

    let environment_pointers: Option<Vec<*const libc::c_char>> =
        environment_cstrings.as_ref().map(|entries| {
            let mut pointers: Vec<*const libc::c_char> =
                entries.iter().map(|value| value.as_ptr()).collect();
            pointers.push(std::ptr::null());
            pointers
        });

    let resource_limits = prepared.resource_limits;
    let maximum_output_bytes = prepared.maximum_output_bytes;

    let start_nanoseconds = monotonic_raw_nanoseconds();
    let process_id = unsafe { libc::fork() };
    if process_id < 0 {
        if capture_output {
            unsafe {
                libc::close(stdout_pipe[0]);
                libc::close(stdout_pipe[1]);
                libc::close(stderr_pipe[0]);
                libc::close(stderr_pipe[1]);
            }
        }
        return Err("fork() failed".to_string());
    }

    if process_id == 0 {
        // Strictly async-signal-safe calls only between fork() and execve().
        unsafe {
            let _ = libc::setpgid(0, 0);
        }
        if let Some(limits) = resource_limits.as_ref() {
            unsafe {
                apply_child_rlimits(limits);
            }
        }
        if let Some(directory) = directory_cstr.as_ref() {
            let _ = unsafe { libc::chdir(directory.as_ptr()) };
        }
        let devnull_read = unsafe { libc::open(c"/dev/null".as_ptr(), libc::O_RDONLY) };
        if devnull_read >= 0 {
            unsafe {
                libc::dup2(devnull_read, libc::STDIN_FILENO);
                libc::close(devnull_read);
            }
        }
        if capture_output {
            unsafe {
                libc::dup2(stdout_pipe[1], libc::STDOUT_FILENO);
                libc::dup2(stderr_pipe[1], libc::STDERR_FILENO);
                libc::close(stdout_pipe[0]);
                libc::close(stdout_pipe[1]);
                libc::close(stderr_pipe[0]);
                libc::close(stderr_pipe[1]);
            }
        } else {
            let devnull_write = unsafe { libc::open(c"/dev/null".as_ptr(), libc::O_WRONLY) };
            if devnull_write >= 0 {
                unsafe {
                    libc::dup2(devnull_write, libc::STDOUT_FILENO);
                    libc::dup2(devnull_write, libc::STDERR_FILENO);
                    libc::close(devnull_write);
                }
            }
        }
        #[cfg(all(target_os = "linux", any(target_arch = "x86_64", target_arch = "aarch64")))]
        if let Some(filters) = seccomp_filters.as_ref() {
            if !unsafe { sandbox::apply_linux_seccomp_in_child(filters) } {
                unsafe {
                    libc::_exit(126);
                }
            }
        }
        unsafe {
            if let Some(env_pointers) = environment_pointers.as_ref() {
                libc::execve(
                    program.as_ptr(),
                    argument_pointers.as_ptr(),
                    env_pointers.as_ptr(),
                );
            } else {
                libc::execv(program.as_ptr(), argument_pointers.as_ptr());
            }
            libc::_exit(127);
        }
    }

    // Put child into its own process group from parent too to prevent race.
    unsafe {
        let _ = libc::setpgid(process_id, process_id);
    }

    // Close parent's copy of the bwrap seccomp pipe so child receives clean EOF.
    #[cfg(target_os = "linux")]
    if let Some(descriptor) = prepared.seccomp_pipe_read_descriptor.take() {
        unsafe {
            libc::close(descriptor);
        }
    }

    let timed_out_flag = Arc::new(AtomicBool::new(false));
    let watchdog = timeout_milliseconds
        .map(|limit| WatchdogGuard::start(process_id, limit, Arc::clone(&timed_out_flag)));

    let (stdout, stderr) = if capture_output {
        unsafe {
            libc::close(stdout_pipe[1]);
            libc::close(stderr_pipe[1]);
        }
        let stderr_descriptor = stderr_pipe[0];
        let stderr_cap = maximum_output_bytes;
        let stderr_reader = thread::spawn(move || {
            read_descriptor_to_string_capped(stderr_descriptor, stderr_cap)
        });
        let stdout_text = read_descriptor_to_string_capped(stdout_pipe[0], maximum_output_bytes);
        let stderr_text = stderr_reader.join().unwrap_or_default();
        (stdout_text, stderr_text)
    } else {
        (String::new(), String::new())
    };

    let mut status: libc::c_int = 0;
    let mut usage: libc::rusage = unsafe { std::mem::zeroed() };
    loop {
        let waited = unsafe { libc::wait4(process_id, &mut status, 0, &mut usage) };
        if waited >= 0 {
            break;
        }
        if std::io::Error::last_os_error().raw_os_error() == Some(libc::EINTR) {
            continue;
        }
        drop(watchdog);
        unsafe {
            libc::kill(-process_id, libc::SIGKILL);
        }
        return Err("wait4() failed".to_string());
    }
    let end_nanoseconds = monotonic_raw_nanoseconds();
    drop(watchdog);

    // Final process-group sweep: kill any detached grandchildren spawned by the child.
    unsafe {
        libc::kill(-process_id, libc::SIGKILL);
    }
    drop(prepared);

    let timed_out = timed_out_flag.load(Ordering::SeqCst);
    let exit_code = if timed_out {
        -1
    } else if libc::WIFEXITED(status) {
        libc::WEXITSTATUS(status)
    } else if libc::WIFSIGNALED(status) {
        128 + libc::WTERMSIG(status)
    } else {
        1
    };

    let elapsed_nanoseconds = end_nanoseconds.saturating_sub(start_nanoseconds);
    let wall_microseconds = (elapsed_nanoseconds + 500) / 1_000;
    let wall_milliseconds = round_three((elapsed_nanoseconds as f64) / 1_000_000.0);

    let sample = RunSample {
        exit_code,
        wall_milliseconds,
        user_milliseconds: round_three(timeval_to_milliseconds(usage.ru_utime)),
        system_milliseconds: round_three(timeval_to_milliseconds(usage.ru_stime)),
        peak_rss_kilobytes: maximum_rss_to_kilobytes(usage.ru_maxrss),
        voluntary_context_switches: usage.ru_nvcsw as i64,
        involuntary_context_switches: usage.ru_nivcsw as i64,
        minor_page_faults: usage.ru_minflt as i64,
        major_page_faults: usage.ru_majflt as i64,
    };

    let final_stderr = if timed_out {
        let limit = timeout_milliseconds.unwrap_or(0);
        format!("Timed out after {limit}ms\n{stderr}")
    } else {
        stderr
    };

    Ok(ExecutionOutput {
        sample,
        wall_microseconds,
        timed_out,
        stdout,
        stderr: final_stderr,
    })
}

#[cfg(not(unix))]
pub fn execute_command_with_sandbox(
    command: &[String],
    working_directory: Option<&Path>,
    timeout_milliseconds: Option<u64>,
    capture_output: bool,
    _policy: &SandboxPolicy,
) -> Result<ExecutionOutput, String> {
    execute_command(command, working_directory, timeout_milliseconds, capture_output)
}

#[cfg(not(unix))]
fn build_windows_command(command: &[String]) -> std::process::Command {
    use std::path::PathBuf;
    use std::process::Command;

    let program = &command[0];
    let lower = program.to_ascii_lowercase();
    if lower.ends_with(".cmd") || lower.ends_with(".bat") {
        let mut builder = Command::new("cmd.exe");
        builder.args(["/D", "/C", program]);
        builder.args(&command[1..]);
        return builder;
    }
    if program.contains('\\') || program.contains('/') || lower.ends_with(".exe") || lower.ends_with(".com") {
        let mut builder = Command::new(program);
        builder.args(&command[1..]);
        return builder;
    }

    if let Some(path_var) = std::env::var_os("PATH") {
        let extensions = [".exe", ".com", ".cmd", ".bat"];
        for extension in extensions {
            for directory in std::env::split_paths(&path_var) {
                let candidate: PathBuf = directory.join(format!("{program}{extension}"));
                if candidate.is_file() {
                    if extension == ".cmd" || extension == ".bat" {
                        let mut builder = Command::new("cmd.exe");
                        builder.arg("/D").arg("/C").arg(&candidate);
                        builder.args(&command[1..]);
                        return builder;
                    }
                    let mut builder = Command::new(&candidate);
                    builder.args(&command[1..]);
                    return builder;
                }
            }
        }
    }

    let mut builder = Command::new(program);
    builder.args(&command[1..]);
    builder
}

#[cfg(not(unix))]
pub fn execute_command(
    command: &[String],
    working_directory: Option<&Path>,
    timeout_milliseconds: Option<u64>,
    capture_output: bool,
) -> Result<ExecutionOutput, String> {
    use std::io::Read;
    use std::process::Stdio;
    use std::thread;
    use std::time::{Duration, Instant};

    if command.is_empty() {
        return Err("empty command".to_string());
    }

    let mut builder = build_windows_command(command);
    if let Some(directory) = working_directory {
        builder.current_dir(directory);
    }
    builder.stdin(Stdio::null());
    if capture_output {
        builder.stdout(Stdio::piped()).stderr(Stdio::piped());
    } else {
        builder.stdout(Stdio::null()).stderr(Stdio::null());
    }

    let started = Instant::now();
    let mut child = builder
        .spawn()
        .map_err(|error| format!("failed to spawn {}: {error}", command[0]))?;

    let stdout_reader = child.stdout.take().map(|mut handle| {
        thread::spawn(move || {
            let mut bytes = Vec::new();
            let _ = handle.read_to_end(&mut bytes);
            String::from_utf8_lossy(&bytes).into_owned()
        })
    });
    let stderr_reader = child.stderr.take().map(|mut handle| {
        thread::spawn(move || {
            let mut bytes = Vec::new();
            let _ = handle.read_to_end(&mut bytes);
            String::from_utf8_lossy(&bytes).into_owned()
        })
    });

    let mut timed_out = false;
    let exit_status = if let Some(limit) = timeout_milliseconds {
        let deadline = started + Duration::from_millis(limit);
        loop {
            match child.try_wait() {
                Ok(Some(status)) => break Some(status),
                Ok(None) => {
                    if Instant::now() >= deadline {
                        timed_out = true;
                        let _ = child.kill();
                        let _ = child.wait();
                        break None;
                    }
                    thread::sleep(Duration::from_millis(5));
                }
                Err(error) => return Err(format!("wait failed: {error}")),
            }
        }
    } else {
        Some(
            child
                .wait()
                .map_err(|error| format!("wait failed: {error}"))?,
        )
    };

    let elapsed = started.elapsed();
    let stdout = stdout_reader
        .and_then(|handle| handle.join().ok())
        .unwrap_or_default();
    let stderr = stderr_reader
        .and_then(|handle| handle.join().ok())
        .unwrap_or_default();

    let exit_code = if timed_out {
        -1
    } else {
        exit_status.and_then(|status| status.code()).unwrap_or(1)
    };

    let elapsed_nanoseconds = elapsed.as_nanos() as u64;
    let wall_microseconds = (elapsed_nanoseconds + 500) / 1_000;
    let wall_milliseconds = round_three((elapsed_nanoseconds as f64) / 1_000_000.0);

    let sample = RunSample {
        exit_code,
        wall_milliseconds,
        user_milliseconds: 0.0,
        system_milliseconds: 0.0,
        peak_rss_kilobytes: 0,
        voluntary_context_switches: 0,
        involuntary_context_switches: 0,
        minor_page_faults: 0,
        major_page_faults: 0,
    };

    let final_stderr = if timed_out {
        let limit = timeout_milliseconds.unwrap_or(0);
        format!("Timed out after {limit}ms\n{stderr}")
    } else {
        stderr
    };

    Ok(ExecutionOutput {
        sample,
        wall_microseconds,
        timed_out,
        stdout,
        stderr: final_stderr,
    })
}

pub fn probe_toolchain(version_command: &[String], allow_nonzero: bool) -> Option<String> {
    let output = execute_command(version_command, None, Some(10_000), true).ok()?;
    if output.timed_out {
        return None;
    }
    let first_line = output
        .stdout
        .lines()
        .chain(output.stderr.lines())
        .map(str::trim)
        .find(|line| !line.is_empty());
    if output.sample.exit_code != 0 {
        if !allow_nonzero || matches!(output.sample.exit_code, 126 | 127) {
            return None;
        }
        return first_line.map(str::to_string);
    }
    Some(first_line.unwrap_or("installed").to_string())
}

fn summarize_samples(samples: &[RunSample]) -> SummaryStatistics {
    let mut walls: Vec<f64> = samples.iter().map(|sample| sample.wall_milliseconds).collect();
    walls.sort_by(f64::total_cmp);
    let median = quantile(&walls, 0.5);
    let interquartile_range = quantile(&walls, 0.75) - quantile(&walls, 0.25);
    let mean = if walls.is_empty() {
        0.0
    } else {
        walls.iter().sum::<f64>() / (walls.len() as f64)
    };
    let peak_rss = samples
        .iter()
        .map(|sample| sample.peak_rss_kilobytes)
        .max()
        .unwrap_or(0);

    SummaryStatistics {
        runs: samples.len(),
        median_milliseconds: round_three(median),
        iqr_milliseconds: round_three(interquartile_range),
        minimum_milliseconds: round_three(*walls.first().unwrap_or(&0.0)),
        maximum_milliseconds: round_three(*walls.last().unwrap_or(&0.0)),
        mean_milliseconds: round_three(mean),
        peak_rss_kilobytes: peak_rss,
        high_variance: median > 0.0 && (interquartile_range / median) > 0.05,
    }
}

pub fn run_measure_command(arguments: &[String]) -> ExitCode {
    let mut warmup: usize = 0;
    let mut runs: usize = 1;
    let mut directory: Option<PathBuf> = None;
    let mut output_path: Option<PathBuf> = None;
    let mut capture_stdout = false;
    let mut command: Vec<String> = Vec::new();

    let mut index = 0;
    while index < arguments.len() {
        match arguments[index].as_str() {
            "--warmup" => {
                index += 1;
                warmup = arguments
                    .get(index)
                    .and_then(|value| value.parse().ok())
                    .unwrap_or(0);
            }
            "--runs" => {
                index += 1;
                runs = arguments
                    .get(index)
                    .and_then(|value| value.parse().ok())
                    .unwrap_or(1)
                    .max(1);
            }
            "--directory" => {
                index += 1;
                directory = arguments.get(index).map(PathBuf::from);
            }
            "--output" => {
                index += 1;
                output_path = arguments.get(index).map(PathBuf::from);
            }
            "--capture-stdout" => {
                capture_stdout = true;
            }
            "--" => {
                command = arguments[index + 1..].to_vec();
                break;
            }
            other => {
                eprintln!("codework-runner: unknown option \"{other}\"");
                return ExitCode::from(2);
            }
        }
        index += 1;
    }

    if command.is_empty() {
        eprintln!(
            "usage: test measure [--warmup <n>] [--runs <n>] [--directory <path>] [--output <json>] [--capture-stdout] -- <command> [arguments...]"
        );
        return ExitCode::from(2);
    }

    for _ in 0..warmup {
        if let Err(error) = execute_command(&command, directory.as_deref(), None, false) {
            eprintln!("codework-runner: warmup failed: {error}");
            return ExitCode::from(1);
        }
    }

    let mut samples = Vec::with_capacity(runs);
    let mut last_stdout = None;
    let mut last_stderr = None;

    for run_index in 0..runs {
        let should_capture = capture_stdout && run_index + 1 == runs;
        match execute_command(&command, directory.as_deref(), None, should_capture) {
            Ok(output) => {
                let code = output.sample.exit_code;
                samples.push(output.sample);
                if should_capture {
                    last_stdout = Some(output.stdout);
                    last_stderr = Some(output.stderr);
                }
                if code != 0 {
                    break;
                }
            }
            Err(error) => {
                eprintln!("codework-runner: execution failed: {error}");
                return ExitCode::from(1);
            }
        }
    }

    #[cfg(unix)]
    let clock = "CLOCK_MONOTONIC_RAW";
    #[cfg(not(unix))]
    let clock = "std::time::Instant";

    let report = MeasurementReport {
        engine: "codework-measure",
        clock,
        platform: format!("{}-{}", std::env::consts::OS, std::env::consts::ARCH),
        command,
        warmup,
        runs,
        summary: summarize_samples(&samples),
        samples,
        stdout: last_stdout,
        stderr: last_stderr,
    };

    let json = serde_json::to_string_pretty(&report).expect("serialize measurement report");
    if let Some(path) = output_path {
        if let Some(parent) = path.parent() {
            let _ = fs::create_dir_all(parent);
        }
        fs::write(&path, format!("{json}\n")).expect("write measurement report");
    } else {
        println!("{json}");
    }

    if report.samples.iter().any(|sample| sample.exit_code != 0) {
        ExitCode::from(1)
    } else {
        ExitCode::SUCCESS
    }
}
