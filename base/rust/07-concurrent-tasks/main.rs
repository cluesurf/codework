use std::env;
use std::fs;
use std::io::{self, BufWriter, ErrorKind, Read, Write};
use std::net::{SocketAddr, TcpStream, ToSocketAddrs};
use std::process;
use std::sync::atomic::{AtomicUsize, Ordering};
use std::thread;
use std::time::{Duration, Instant};

struct Job {
    id: String,
    timeout_ms: u64,
}

enum Outcome {
    Ok(i64),
    HttpError(u16),
    Timeout,
}

struct JobResult {
    id: String,
    outcome: Outcome,
}

fn percent_encode(input: &str) -> String {
    let mut out = String::with_capacity(input.len());
    for &b in input.as_bytes() {
        if b.is_ascii_alphanumeric() || matches!(b, b'-' | b'_' | b'.' | b'~') {
            out.push(b as char);
        } else {
            out.push_str(&format!("%{:02X}", b));
        }
    }
    out
}

fn decode_chunked(body: &[u8]) -> Option<Vec<u8>> {
    let mut out = Vec::new();
    let mut pos = 0usize;
    while pos < body.len() {
        let line_end = body[pos..]
            .windows(2)
            .position(|w| w == b"\r\n")
            .map(|p| pos + p)?;
        let size_line = std::str::from_utf8(&body[pos..line_end]).ok()?;
        let hex_part = size_line.split(';').next().unwrap_or("").trim();
        let chunk_len = usize::from_str_radix(hex_part, 16).ok()?;
        pos = line_end + 2;
        if chunk_len == 0 {
            return Some(out);
        }
        if pos + chunk_len > body.len() {
            return None;
        }
        out.extend_from_slice(&body[pos..pos + chunk_len]);
        pos += chunk_len;
        if pos + 2 <= body.len() && &body[pos..pos + 2] == b"\r\n" {
            pos += 2;
        }
    }
    Some(out)
}

fn find_header_end(buf: &[u8]) -> Option<(usize, usize)> {
    if let Some(p) = buf.windows(4).position(|w| w == b"\r\n\r\n") {
        return Some((p, p + 4));
    }
    if let Some(p) = buf.windows(2).position(|w| w == b"\n\n") {
        return Some((p, p + 2));
    }
    None
}

fn execute_job(addr: SocketAddr, host_header: &str, job: &Job) -> JobResult {
    let deadline = Instant::now() + Duration::from_millis(job.timeout_ms);
    let remaining = deadline.saturating_duration_since(Instant::now());
    if remaining.is_zero() {
        return JobResult {
            id: job.id.clone(),
            outcome: Outcome::Timeout,
        };
    }

    let mut stream = match TcpStream::connect_timeout(&addr, remaining) {
        Ok(s) => s,
        Err(_) => {
            return JobResult {
                id: job.id.clone(),
                outcome: Outcome::Timeout,
            };
        }
    };

    let req = format!(
        "GET /job/{} HTTP/1.1\r\nHost: {}\r\nConnection: close\r\n\r\n",
        percent_encode(&job.id),
        host_header
    );

    let write_rem = deadline.saturating_duration_since(Instant::now());
    if write_rem.is_zero()
        || stream.set_write_timeout(Some(write_rem)).is_err()
        || stream.write_all(req.as_bytes()).is_err()
    {
        return JobResult {
            id: job.id.clone(),
            outcome: Outcome::Timeout,
        };
    }

    let mut response = Vec::with_capacity(512);
    let mut chunk = [0u8; 4096];
    loop {
        let read_rem = deadline.saturating_duration_since(Instant::now());
        if read_rem.is_zero() {
            return JobResult {
                id: job.id.clone(),
                outcome: Outcome::Timeout,
            };
        }
        if stream.set_read_timeout(Some(read_rem)).is_err() {
            return JobResult {
                id: job.id.clone(),
                outcome: Outcome::Timeout,
            };
        }
        match stream.read(&mut chunk) {
            Ok(0) => break,
            Ok(n) => response.extend_from_slice(&chunk[..n]),
            Err(e) if e.kind() == ErrorKind::Interrupted => continue,
            Err(_) => {
                return JobResult {
                    id: job.id.clone(),
                    outcome: Outcome::Timeout,
                };
            }
        }
    }

    let (hdr_end, body_start) = match find_header_end(&response) {
        Some(pair) => pair,
        None => {
            return JobResult {
                id: job.id.clone(),
                outcome: Outcome::Timeout,
            };
        }
    };

    let headers_str = match std::str::from_utf8(&response[..hdr_end]) {
        Ok(s) => s,
        Err(_) => {
            return JobResult {
                id: job.id.clone(),
                outcome: Outcome::Timeout,
            };
        }
    };

    let status_line = headers_str.lines().next().unwrap_or("");
    let status_code: u16 = match status_line
        .split_whitespace()
        .nth(1)
        .and_then(|s| s.parse().ok())
    {
        Some(code) => code,
        None => {
            return JobResult {
                id: job.id.clone(),
                outcome: Outcome::Timeout,
            };
        }
    };

    if status_code != 200 {
        return JobResult {
            id: job.id.clone(),
            outcome: Outcome::HttpError(status_code),
        };
    }

    let is_chunked = headers_str.lines().skip(1).any(|line| {
        if let Some((k, v)) = line.split_once(':') {
            k.trim().eq_ignore_ascii_case("transfer-encoding")
                && v.to_ascii_lowercase().contains("chunked")
        } else {
            false
        }
    });

    let raw_body = &response[body_start..];
    let decoded_storage;
    let body_bytes: &[u8] = if is_chunked {
        match decode_chunked(raw_body) {
            Some(v) => {
                decoded_storage = v;
                &decoded_storage
            }
            None => {
                return JobResult {
                    id: job.id.clone(),
                    outcome: Outcome::Timeout,
                };
            }
        }
    } else {
        raw_body
    };

    match std::str::from_utf8(body_bytes)
        .ok()
        .and_then(|s| s.trim().parse::<i64>().ok())
    {
        Some(value) => JobResult {
            id: job.id.clone(),
            outcome: Outcome::Ok(value),
        },
        None => JobResult {
            id: job.id.clone(),
            outcome: Outcome::Timeout,
        },
    }
}

fn parse_base_url(base_url: &str) -> (String, SocketAddr) {
    let stripped = base_url
        .strip_prefix("http://")
        .unwrap_or(base_url)
        .split('/')
        .next()
        .unwrap_or(base_url);

    let host_port = if stripped.contains(':') {
        stripped.to_string()
    } else {
        format!("{}:80", stripped)
    };

    let addr = host_port
        .to_socket_addrs()
        .ok()
        .and_then(|mut it| it.next())
        .unwrap_or_else(|| {
            eprintln!("Failed to resolve {}", host_port);
            process::exit(1);
        });

    (host_port, addr)
}

fn main() {
    let mut args = env::args().skip(1);
    let base_url = match args.next() {
        Some(v) => v,
        None => {
            eprintln!("Usage: program <base_url> <jobs_file> <concurrency>");
            process::exit(1);
        }
    };
    let jobs_path = match args.next() {
        Some(v) => v,
        None => {
            eprintln!("Usage: program <base_url> <jobs_file> <concurrency>");
            process::exit(1);
        }
    };
    let concurrency: usize = args
        .next()
        .and_then(|s| s.parse().ok())
        .unwrap_or(4)
        .max(1);

    let (host_header, addr) = parse_base_url(&base_url);

    let content = fs::read_to_string(&jobs_path).unwrap_or_else(|e| {
        eprintln!("Failed to read {}: {}", jobs_path, e);
        process::exit(1);
    });

    let mut jobs = Vec::new();
    for raw in content.lines() {
        let line = raw.trim();
        if line.is_empty() || line.starts_with('#') {
            continue;
        }
        let mut parts = line.split_whitespace();
        if let (Some(id), Some(timeout_raw)) = (parts.next(), parts.next()) {
            if let Ok(timeout_ms) = timeout_raw.parse::<u64>() {
                jobs.push(Job {
                    id: id.to_string(),
                    timeout_ms,
                });
            }
        }
    }

    let worker_count = concurrency.min(jobs.len());
    let next_index = AtomicUsize::new(0);
    let mut results: Vec<JobResult> = Vec::with_capacity(jobs.len());

    if worker_count > 0 {
        let jobs_ref = &jobs;
        let next_ref = &next_index;
        let host_ref = &host_header;

        let chunks: Vec<Vec<JobResult>> = thread::scope(|scope| {
            let mut handles = Vec::with_capacity(worker_count);
            for _ in 0..worker_count {
                handles.push(scope.spawn(move || {
                    let mut local = Vec::new();
                    loop {
                        let idx = next_ref.fetch_add(1, Ordering::Relaxed);
                        if idx >= jobs_ref.len() {
                            break;
                        }
                        local.push(execute_job(addr, host_ref, &jobs_ref[idx]));
                    }
                    local
                }));
            }
            handles
                .into_iter()
                .map(|h| h.join().unwrap())
                .collect()
        });

        for chunk in chunks {
            results.extend(chunk);
        }
    }

    results.sort_by(|a, b| a.id.cmp(&b.id));

    let stdout = io::stdout();
    let mut out = BufWriter::new(stdout.lock());
    let mut completed: usize = 0;
    let mut failed: usize = 0;
    let mut checksum: i64 = 0;

    for res in &results {
        match res.outcome {
            Outcome::Ok(val) => {
                completed += 1;
                checksum += val;
                writeln!(out, "{} ok {}", res.id, val).unwrap();
            }
            Outcome::HttpError(code) => {
                failed += 1;
                writeln!(out, "{} http_error {}", res.id, code).unwrap();
            }
            Outcome::Timeout => {
                failed += 1;
                writeln!(out, "{} timeout", res.id).unwrap();
            }
        }
    }
    writeln!(
        out,
        "completed {} failed {} checksum {}",
        completed, failed, checksum
    )
    .unwrap();
}
