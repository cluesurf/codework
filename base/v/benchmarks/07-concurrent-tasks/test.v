module main

import os

fn main() {
	if os.args.len < 3 {
		eprintln('Usage: program <base_url> <jobs_file> <concurrency>')
		exit(1)
	}

	base_url := os.args[1]
	jobs_path := os.args[2]
	mut concurrency := 4
	if os.args.len > 3 {
		parsed := os.args[3].int()
		concurrency = if parsed > 1 { parsed } else { 1 }
	}

	content := os.read_file(jobs_path) or {
		eprintln('Failed to open ${jobs_path}')
		exit(1)
	}

	mut jobs := []Job{}
	for raw_line in content.split_into_lines() {
		line := raw_line.trim_space()
		if line.len == 0 || line[0] == `#` {
			continue
		}
		mut i := 0
		for i < line.len && line[i] != ` ` && line[i] != `\t` {
			i++
		}
		id := line[..i]
		for i < line.len && (line[i] == ` ` || line[i] == `\t`) {
			i++
		}
		if i < line.len {
			timeout_ms := line[i..].trim_space().i64()
			jobs << Job{
				id: id
				timeout_ms: timeout_ms
			}
		}
	}

	results := run_all_jobs(base_url, jobs, concurrency)

	mut completed := 0
	mut failed := 0
	mut checksum := i64(0)

	for res in results {
		match res.kind {
			.ok {
				completed++
				checksum += res.detail
				println('${res.id} ok ${res.detail}')
			}
			.http_error {
				failed++
				println('${res.id} http_error ${res.detail}')
			}
			.timeout {
				failed++
				println('${res.id} timeout')
			}
		}
	}
	println('completed ${completed} failed ${failed} checksum ${checksum}')
}
