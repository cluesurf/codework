//! Low-overhead benchmark measurement kernel for `codework`.
//!
//! Spawns the target command directly via `fork` + `execvp` (zero shell
//! overhead, zero `/usr/bin/time` wrapper process), times wall clock via
//! `clock_gettime(CLOCK_MONOTONIC_RAW)`, and collects kernel `rusage`
//! (`ru_utime`, `ru_stime`, `ru_maxrss`, context switches, page faults)
//! from `wait4()`.
//!
//! Usage:
//!   test [--warmup <n>] [--runs <n>] [--directory <path>]
//!        [--output <json>] [--capture-stdout] -- <command> [arguments...]

use serde::Serialize;
use std::ffi::CString;
use std::fs;
use std::io::Read;
use std::os::unix::io::FromRawFd;
use std::path::PathBuf;
use std::process::ExitCode;

#[derive(Debug, Serialize)]
struct RunSample {
    exit_code: i32,
    wall_milliseconds: f64,
    user_milliseconds: f64,
    system_milliseconds: f64,
    peak_rss_kilobytes: i64,
    voluntary_context_switches: i64,
    involuntary_context_switches: i64,
    minor_page_faults: i64,
    major_page_faults: i64,
}

#[derive(Debug, Serialize)]
struct SummaryStatistics {
    runs: usize,
    median_milliseconds: f64,
    iqr_milliseconds: f64,
    min_milliseconds: f64,
    max_milliseconds: f64,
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

fn monotonic_raw_nanoseconds() -> u64 {
    let mut ts = libc::timespec {
        tv_sec: 0,
        tv_nsec: 0,
    };
    let rc = unsafe { libc::clock_gettime(libc::CLOCK_MONOTONIC_RAW, &mut ts) };
    if rc != 0 {
        panic!("clock_gettime(CLOCK_MONOTONIC_RAW) failed");
    }
    (ts.tv_sec as u64) * 1_000_000_000u64 + (ts.tv_nsec as u64)
}

fn timeval_to_milliseconds(tv: libc::timeval) -> f64 {
    (tv.tv_sec as f64) * 1_000.0 + (tv.tv_usec as f64) / 1_000.0
}

fn maxrss_to_kilobytes(raw: libc::c_long) -> i64 {
    // macOS reports ru_maxrss in bytes; Linux reports it in kilobytes.
    #[cfg(target_os = "macos")]
    {
        (raw as i64) / 1024
    }
    #[cfg(not(target_os = "macos"))]
    {
        raw as i64
    }
}

fn execute_once(
    program: &CString,
    argv: &[CString],
    working_directory: Option<&CString>,
    capture_output: bool,
) -> Result<(RunSample, Option<String>, Option<String>), String> {
    let mut stdout_pipe = [-1 as libc::c_int; 2];
    let mut stderr_pipe = [-1 as libc::c_int; 2];

    if capture_output {
        if unsafe { libc::pipe(stdout_pipe.as_mut_ptr()) } != 0 {
            return Err("failed to create stdout pipe".to_string());
        }
        if unsafe { libc::pipe(stderr_pipe.as_mut_ptr()) } != 0 {
            return Err("failed to create stderr pipe".to_string());
        }
    }

    let mut argv_ptrs: Vec<*const libc::c_char> = argv.iter().map(|s| s.as_ptr()).collect();
    argv_ptrs.push(std::ptr::null());

    let start_ns = monotonic_raw_nanoseconds();
    let pid = unsafe { libc::fork() };
    if pid < 0 {
        return Err("fork() failed".to_string());
    }

    if pid == 0 {
        // Child process
        if let Some(dir) = working_directory {
            let _ = unsafe { libc::chdir(dir.as_ptr()) };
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
            let devnull = CString::new("/dev/null").unwrap();
            let fd = unsafe { libc::open(devnull.as_ptr(), libc::O_WRONLY) };
            if fd >= 0 {
                unsafe {
                    libc::dup2(fd, libc::STDOUT_FILENO);
                    libc::dup2(fd, libc::STDERR_FILENO);
                    libc::close(fd);
                }
            }
        }
        unsafe {
            libc::execvp(program.as_ptr(), argv_ptrs.as_ptr());
            libc::_exit(127);
        }
    }

    // Parent process
    let mut captured_stdout = None;
    let mut captured_stderr = None;

    if capture_output {
        unsafe {
            libc::close(stdout_pipe[1]);
            libc::close(stderr_pipe[1]);
        }
        let mut out_file = unsafe { fs::File::from_raw_fd(stdout_pipe[0]) };
        let mut err_file = unsafe { fs::File::from_raw_fd(stderr_pipe[0]) };
        let mut out_bytes = Vec::new();
        let mut err_bytes = Vec::new();
        let _ = out_file.read_to_end(&mut out_bytes);
        let _ = err_file.read_to_end(&mut err_bytes);
        captured_stdout = Some(String::from_utf8_lossy(&out_bytes).into_owned());
        captured_stderr = Some(String::from_utf8_lossy(&err_bytes).into_owned());
    }

    let mut status: libc::c_int = 0;
    let mut usage: libc::rusage = unsafe { std::mem::zeroed() };
    let waited = unsafe { libc::wait4(pid, &mut status, 0, &mut usage) };
    let end_ns = monotonic_raw_nanoseconds();

    if waited < 0 {
        return Err("wait4() failed".to_string());
    }

    let exit_code = if libc::WIFEXITED(status) {
        libc::WEXITSTATUS(status)
    } else if libc::WIFSIGNALED(status) {
        128 + libc::WTERMSIG(status)
    } else {
        1
    };

    let wall_ms = (end_ns.saturating_sub(start_ns) as f64) / 1_000_000.0;
    let sample = RunSample {
        exit_code,
        wall_milliseconds: round3(wall_ms),
        user_milliseconds: round3(timeval_to_milliseconds(usage.ru_utime)),
        system_milliseconds: round3(timeval_to_milliseconds(usage.ru_stime)),
        peak_rss_kilobytes: maxrss_to_kilobytes(usage.ru_maxrss),
        voluntary_context_switches: usage.ru_nvcsw as i64,
        involuntary_context_switches: usage.ru_nivcsw as i64,
        minor_page_faults: usage.ru_minflt as i64,
        major_page_faults: usage.ru_majflt as i64,
    };

    Ok((sample, captured_stdout, captured_stderr))
}

fn round3(value: f64) -> f64 {
    (value * 1_000.0).round() / 1_000.0
}

fn quantile(sorted: &[f64], p: f64) -> f64 {
    if sorted.is_empty() {
        return 0.0;
    }
    let idx = ((sorted.len() - 1) as f64) * p;
    let lo = idx.floor() as usize;
    let hi = idx.ceil() as usize;
    let frac = idx - (lo as f64);
    sorted[lo] * (1.0 - frac) + sorted[hi] * frac
}

fn summarize(samples: &[RunSample]) -> SummaryStatistics {
    let mut walls: Vec<f64> = samples.iter().map(|s| s.wall_milliseconds).collect();
    walls.sort_by(|a, b| a.total_cmp(b));
    let median = quantile(&walls, 0.5);
    let iqr = quantile(&walls, 0.75) - quantile(&walls, 0.25);
    let mean = if walls.is_empty() {
        0.0
    } else {
        walls.iter().sum::<f64>() / (walls.len() as f64)
    };
    let peak_rss = samples
        .iter()
        .map(|s| s.peak_rss_kilobytes)
        .max()
        .unwrap_or(0);
    let high_variance = median > 0.0 && (iqr / median) > 0.05;

    SummaryStatistics {
        runs: samples.len(),
        median_milliseconds: round3(median),
        iqr_milliseconds: round3(iqr),
        min_milliseconds: round3(*walls.first().unwrap_or(&0.0)),
        max_milliseconds: round3(*walls.last().unwrap_or(&0.0)),
        mean_milliseconds: round3(mean),
        peak_rss_kilobytes: peak_rss,
        high_variance,
    }
}

fn main() -> ExitCode {
    let args: Vec<String> = std::env::args().skip(1).collect();
    let mut warmup: usize = 0;
    let mut runs: usize = 1;
    let mut directory: Option<PathBuf> = None;
    let mut output_path: Option<PathBuf> = None;
    let mut capture_stdout = false;
    let mut command: Vec<String> = Vec::new();

    let mut i = 0;
    while i < args.len() {
        match args[i].as_str() {
            "--warmup" => {
                i += 1;
                warmup = args.get(i).and_then(|v| v.parse().ok()).unwrap_or(0);
            }
            "--runs" => {
                i += 1;
                runs = args.get(i).and_then(|v| v.parse().ok()).unwrap_or(1).max(1);
            }
            "--directory" => {
                i += 1;
                if let Some(v) = args.get(i) {
                    directory = Some(PathBuf::from(v));
                }
            }
            "--output" => {
                i += 1;
                if let Some(v) = args.get(i) {
                    output_path = Some(PathBuf::from(v));
                }
            }
            "--capture-stdout" => {
                capture_stdout = true;
            }
            "--" => {
                command = args[i + 1..].to_vec();
                break;
            }
            other => {
                eprintln!("codework-measure: unknown option \"{other}\"");
                return ExitCode::from(2);
            }
        }
        i += 1;
    }

    if command.is_empty() {
        eprintln!(
            "usage: codework-measure [--warmup <n>] [--runs <n>] [--directory <path>] [--output <json>] [--capture-stdout] -- <command> [arguments...]"
        );
        return ExitCode::from(2);
    }

    let program = CString::new(command[0].as_str()).expect("invalid program string");
    let c_argv: Vec<CString> = command
        .iter()
        .map(|s| CString::new(s.as_str()).expect("invalid argument string"))
        .collect();
    let c_dir = directory
        .as_ref()
        .map(|d| CString::new(d.to_string_lossy().as_ref()).expect("invalid directory"));

    for _ in 0..warmup {
        if let Err(err) = execute_once(&program, &c_argv, c_dir.as_ref(), false) {
            eprintln!("codework-measure: warmup failed: {err}");
            return ExitCode::from(1);
        }
    }

    let mut samples = Vec::with_capacity(runs);
    let mut last_stdout = None;
    let mut last_stderr = None;

    for run_index in 0..runs {
        let should_capture = capture_stdout && run_index + 1 == runs;
        match execute_once(&program, &c_argv, c_dir.as_ref(), should_capture) {
            Ok((sample, out, err)) => {
                let code = sample.exit_code;
                samples.push(sample);
                if should_capture {
                    last_stdout = out;
                    last_stderr = err;
                }
                if code != 0 {
                    break;
                }
            }
            Err(err) => {
                eprintln!("codework-measure: execution failed: {err}");
                return ExitCode::from(1);
            }
        }
    }

    let summary = summarize(&samples);
    let report = MeasurementReport {
        engine: "codework-measure",
        clock: "CLOCK_MONOTONIC_RAW",
        platform: format!("{}-{}", std::env::consts::OS, std::env::consts::ARCH),
        command,
        warmup,
        runs,
        summary,
        samples,
        stdout: last_stdout,
        stderr: last_stderr,
    };

    let json = serde_json::to_string_pretty(&report).expect("serialize report");
    if let Some(path) = output_path {
        if let Some(parent) = path.parent() {
            let _ = fs::create_dir_all(parent);
        }
        fs::write(&path, format!("{json}\n")).expect("write output report");
    } else {
        println!("{json}");
    }

    let failed = report.samples.iter().any(|s| s.exit_code != 0);
    if failed {
        ExitCode::from(1)
    } else {
        ExitCode::SUCCESS
    }
}
