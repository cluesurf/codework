module main

import io
import net
import os
import sync
import time

struct Job {
	id         string
	timeout_ms i64
}

enum OutcomeKind {
	ok
	http_error
	timeout
}

struct JobResult {
	id     string
	kind   OutcomeKind
	detail i64
}

struct SharedState {
	host        string
	port        string
	host_header string
	jobs        []Job
mut:
	results    []JobResult
	next_index int
	mu         &sync.Mutex = sync.new_mutex()
}

fn percent_encode(src string) string {
	hex := '0123456789ABCDEF'
	mut out := []u8{cap: src.len * 3}
	for b in src.bytes() {
		safe := (b >= `A` && b <= `Z`) || (b >= `a` && b <= `z`)
			|| (b >= `0` && b <= `9`) || b == `-` || b == `_` || b == `.` || b == `~`
		if safe {
			out << b
		} else {
			out << `%`
			out << hex[b >> 4]
			out << hex[b & 0x0F]
		}
	}
	return out.bytestr()
}

fn header_contains_chunked(headers string) bool {
	for raw_line in headers.split_into_lines() {
		colon := raw_line.index(':') or { continue }
		key := raw_line[..colon].trim_space().to_lower()
		if key == 'transfer-encoding' {
			val := raw_line[colon + 1..].to_lower()
			if val.contains('chunked') {
				return true
			}
		}
	}
	return false
}

fn parse_hex(s string) ?int {
	trimmed := s.trim_space()
	if trimmed.len == 0 {
		return none
	}
	mut val := 0
	for c in trimmed.bytes() {
		val *= 16
		if c >= `0` && c <= `9` {
			val += int(c - `0`)
		} else if c >= `a` && c <= `f` {
			val += int(c - `a`) + 10
		} else if c >= `A` && c <= `F` {
			val += int(c - `A`) + 10
		} else {
			return none
		}
	}
	return val
}

fn decode_chunked(raw []u8) ?[]u8 {
	mut out := []u8{cap: raw.len}
	mut pos := 0
	for pos < raw.len {
		mut crlf := pos
		mut found := false
		for crlf + 1 < raw.len {
			if raw[crlf] == `\r` && raw[crlf + 1] == `\n` {
				found = true
				break
			}
			crlf++
		}
		if !found {
			return none
		}
		mut size_line := raw[pos..crlf].bytestr()
		if semi := size_line.index(';') {
			size_line = size_line[..semi]
		}
		chunk_size := parse_hex(size_line) or { return none }
		pos = crlf + 2
		if chunk_size == 0 {
			return out
		}
		if pos + chunk_size > raw.len {
			return none
		}
		out << raw[pos..pos + chunk_size]
		pos += chunk_size
		if pos + 2 <= raw.len && raw[pos] == `\r` && raw[pos + 1] == `\n` {
			pos += 2
		}
	}
	return out
}

fn is_valid_int_str(s string) bool {
	if s.len == 0 {
		return false
	}
	mut start := 0
	if s[0] == `-` {
		if s.len == 1 {
			return false
		}
		start = 1
	}
	for i in start .. s.len {
		if s[i] < `0` || s[i] > `9` {
			return false
		}
	}
	return true
}

fn execute_job(host string, port string, host_header string, job Job) JobResult {
	mut sw := time.new_stopwatch()
	mut rem_ms := job.timeout_ms - sw.elapsed().milliseconds()
	if rem_ms <= 0 {
		return JobResult{
			id: job.id
			kind: .timeout
		}
	}

	mut conn := net.dial_tcp('${host}:${port}') or {
		return JobResult{
			id: job.id
			kind: .timeout
		}
	}
	defer {
		conn.close() or {}
	}

	conn.set_write_timeout(rem_ms * time.millisecond)
	conn.set_read_timeout(rem_ms * time.millisecond)

	encoded_id := percent_encode(job.id)
	request := 'GET /job/${encoded_id} HTTP/1.1\r\nHost: ${host_header}\r\nConnection: close\r\n\r\n'
	conn.write_string(request) or {
		return JobResult{
			id: job.id
			kind: .timeout
		}
	}

	mut resp := []u8{cap: 1024}
	mut chunk := []u8{len: 4096}
	for {
		rem_ms = job.timeout_ms - sw.elapsed().milliseconds()
		if rem_ms <= 0 {
			return JobResult{
				id: job.id
				kind: .timeout
			}
		}
		conn.set_read_timeout(rem_ms * time.millisecond)
		n := conn.read(mut chunk) or {
			if err is io.Eof {
				break
			}
			return JobResult{
				id: job.id
				kind: .timeout
			}
		}
		if n == 0 {
			break
		}
		resp << chunk[..n]
	}

	mut hdr_end := 0
	mut body_start := 0
	mut found_sep := false
	mut i := 0
	for i + 3 < resp.len {
		if resp[i] == `\r` && resp[i + 1] == `\n` && resp[i + 2] == `\r` && resp[i + 3] == `\n` {
			hdr_end = i
			body_start = i + 4
			found_sep = true
			break
		}
		i++
	}
	if !found_sep {
		i = 0
		for i + 1 < resp.len {
			if resp[i] == `\n` && resp[i + 1] == `\n` {
				hdr_end = i
				body_start = i + 2
				found_sep = true
				break
			}
			i++
		}
	}
	if !found_sep {
		return JobResult{
			id: job.id
			kind: .timeout
		}
	}

	headers := resp[..hdr_end].bytestr()
	sp1 := headers.index(' ') or {
		return JobResult{
			id: job.id
			kind: .timeout
		}
	}
	mut p := sp1
	for p < headers.len && headers[p] == ` ` {
		p++
	}
	mut p_end := p
	for p_end < headers.len && headers[p_end] >= `0` && headers[p_end] <= `9` {
		p_end++
	}
	if p_end == p {
		return JobResult{
			id: job.id
			kind: .timeout
		}
	}
	status_code := headers[p..p_end].i64()
	if status_code != 200 {
		return JobResult{
			id: job.id
			kind: .http_error
			detail: status_code
		}
	}

	mut body_bytes := resp[body_start..]
	if header_contains_chunked(headers) {
		body_bytes = decode_chunked(body_bytes) or {
			return JobResult{
				id: job.id
				kind: .timeout
			}
		}
	}

	body_text := body_bytes.bytestr().trim_space()
	if is_valid_int_str(body_text) {
		return JobResult{
			id: job.id
			kind: .ok
			detail: body_text.i64()
		}
	}

	return JobResult{
		id: job.id
		kind: .timeout
	}
}

fn worker(mut shared_state SharedState) {
	for {
		shared_state.mu.lock()
		idx := shared_state.next_index
		if idx < shared_state.jobs.len {
			shared_state.next_index++
		}
		shared_state.mu.unlock()

		if idx >= shared_state.jobs.len {
			break
		}
		res := execute_job(shared_state.host, shared_state.port, shared_state.host_header, shared_state.jobs[idx])
		shared_state.mu.lock()
		shared_state.results[idx] = res
		shared_state.mu.unlock()
	}
}

fn parse_base_url(base_url string) (string, string, string) {
	mut s := base_url
	if s.starts_with('http://') {
		s = s[7..]
	}
	authority := if slash := s.index('/') { s[..slash] } else { s }
	if colon := authority.index(':') {
		host := authority[..colon]
		port := authority[colon + 1..]
		return host, port, '${host}:${port}'
	}
	return authority, '80', '${authority}:80'
}

fn run_all_jobs(base_url string, jobs []Job, concurrency int) []JobResult {
	host, port, host_header := parse_base_url(base_url)
	mut results := []JobResult{len: jobs.len}
	if jobs.len > 0 {
		mut shared_state := &SharedState{
			host: host
			port: port
			host_header: host_header
			jobs: jobs
			results: results
		}
		worker_count := if concurrency < jobs.len { concurrency } else { jobs.len }
		mut threads := []thread{cap: worker_count}
		for _ in 0 .. worker_count {
			threads << spawn worker(mut shared_state)
		}
		threads.wait()
		results = shared_state.results.clone()
		results.sort_with_compare(fn (a &JobResult, b &JobResult) int {
			if a.id < b.id {
				return -1
			}
			if a.id > b.id {
				return 1
			}
			return 0
		})
	}
	return results
}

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
