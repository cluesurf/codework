use std::io;
use std::env;
use std::fs;
use std::fmt;
use code;

fn main() {
    let arguments: [str] = env::args();
    let base_url = arguments[1];
    let jobs_path = arguments[2];
    let concurrency = fmt::parse_int(arguments[3]);

    let content = fs::read_text(jobs_path);
    let mut jobs: [code::JobSpec] = [];
    for line in content.lines() {
        let trimmed = line.trim();
        if trimmed.len() > 0 && !trimmed.starts_with("#") {
            let parts = fmt::split_whitespace(trimmed);
            jobs.push(code::JobSpec {
                identifier: parts[0],
                timeout_milliseconds: fmt::parse_int(parts[1]),
            });
        }
    }

    let output = code::run_concurrent_jobs(base_url, jobs, concurrency);
    for line in output {
        io::println(line);
    }
}
