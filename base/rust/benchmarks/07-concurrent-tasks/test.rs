mod code;

use code::{Job, Outcome};
use std::env;
use std::fs;
use std::io::{self, BufWriter, Write};
use std::process;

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

    let (host_header, addr) = code::parse_base_url(&base_url).unwrap_or_else(|e| {
        eprintln!("{}", e);
        process::exit(1);
    });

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

    let results = code::run_jobs(addr, &host_header, &jobs, concurrency);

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
