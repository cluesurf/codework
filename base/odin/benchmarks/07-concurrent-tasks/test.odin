package main

import "core:bytes"
import "core:fmt"
import "core:net"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"
import "core:sync"
import "core:thread"
import "core:time"

Job :: struct {
	id:         string,
	timeout_ms: i64,
}

Outcome_Kind :: enum {
	Ok,
	Http_Error,
	Timeout,
}

Job_Result :: struct {
	id:     string,
	kind:   Outcome_Kind,
	value:  i64,
	status: int,
}

Shared_State :: struct {
	endpoint:    net.Endpoint,
	host_header: string,
	jobs:        []Job,
	results:     []Job_Result,
	next_index:  int,
}

percent_encode :: proc(input: string) -> string {
	b := strings.builder_make()
	for i := 0; i < len(input); i += 1 {
		ch := input[i]
		is_safe := (ch >= 'A' && ch <= 'Z') ||
			(ch >= 'a' && ch <= 'z') ||
			(ch >= '0' && ch <= '9') ||
			ch == '-' || ch == '_' || ch == '.' || ch == '~'
		if is_safe {
			strings.write_byte(&b, ch)
		} else {
			fmt.sbprintf(&b, "%%%02X", ch)
		}
	}
	return strings.to_string(b)
}

decode_chunked :: proc(body: []u8) -> ([]u8, bool) {
	out := make([dynamic]u8)
	pos := 0
	for pos < len(body) {
		rel := bytes.index(body[pos:], transmute([]u8)string("\r\n"))
		if rel < 0 {
			delete(out)
			return nil, false
		}
		line := string(body[pos:pos + rel])
		if semi := strings.index_byte(line, ';'); semi >= 0 {
			line = line[:semi]
		}
		chunk_len, ok := strconv.parse_int(strings.trim_space(line), 16)
		if !ok {
			delete(out)
			return nil, false
		}
		pos += rel + 2
		if chunk_len == 0 {
			return out[:], true
		}
		if pos + chunk_len > len(body) {
			delete(out)
			return nil, false
		}
		append(&out, ..body[pos:pos + chunk_len])
		pos += chunk_len
		if pos + 2 <= len(body) && body[pos] == '\r' && body[pos + 1] == '\n' {
			pos += 2
		}
	}
	return out[:], true
}

execute_job :: proc(endpoint: net.Endpoint, host_header: string, job: Job) -> Job_Result {
	start := time.now()
	budget := time.Duration(job.timeout_ms) * time.Millisecond

	sock, dial_err := net.dial_tcp(endpoint)
	if dial_err != nil {
		return Job_Result{id = job.id, kind = .Timeout}
	}
	defer net.close(sock)

	remaining := budget - time.since(start)
	if remaining <= 0 {
		return Job_Result{id = job.id, kind = .Timeout}
	}
	_ = net.set_option(sock, .Send_Timeout, remaining)
	_ = net.set_option(sock, .Receive_Timeout, remaining)

	encoded := percent_encode(job.id)
	defer delete(encoded)
	req := fmt.aprintf("GET /job/%s HTTP/1.1\r\nHost: %s\r\nConnection: close\r\n\r\n", encoded, host_header)
	defer delete(req)

	req_bytes := transmute([]u8)req
	sent := 0
	for sent < len(req_bytes) {
		rem := budget - time.since(start)
		if rem <= 0 {
			return Job_Result{id = job.id, kind = .Timeout}
		}
		_ = net.set_option(sock, .Send_Timeout, rem)
		n, send_err := net.send_tcp(sock, req_bytes[sent:])
		if send_err != nil || n <= 0 {
			return Job_Result{id = job.id, kind = .Timeout}
		}
		sent += n
	}

	response := make([dynamic]u8, 0, 512)
	defer delete(response)
	buf: [4096]u8
	for {
		rem := budget - time.since(start)
		if rem <= 0 {
			return Job_Result{id = job.id, kind = .Timeout}
		}
		_ = net.set_option(sock, .Receive_Timeout, rem)
		n, recv_err := net.recv_tcp(sock, buf[:])
		if n > 0 {
			append(&response, ..buf[:n])
		}
		if recv_err != nil {
			if n == 0 && len(response) > 0 {
				break
			}
			return Job_Result{id = job.id, kind = .Timeout}
		}
		if n == 0 {
			break
		}
	}

	hdr_end := bytes.index(response[:], transmute([]u8)string("\r\n\r\n"))
	body_start := hdr_end + 4
	if hdr_end < 0 {
		hdr_end = bytes.index(response[:], transmute([]u8)string("\n\n"))
		body_start = hdr_end + 2
	}
	if hdr_end < 0 {
		return Job_Result{id = job.id, kind = .Timeout}
	}

	headers_str := string(response[:hdr_end])
	header_lines := strings.split_lines(headers_str)
	defer delete(header_lines)
	if len(header_lines) == 0 {
		return Job_Result{id = job.id, kind = .Timeout}
	}

	status_parts := strings.fields(header_lines[0])
	defer delete(status_parts)
	if len(status_parts) < 2 {
		return Job_Result{id = job.id, kind = .Timeout}
	}
	status_code, code_ok := strconv.parse_int(status_parts[1])
	if !code_ok {
		return Job_Result{id = job.id, kind = .Timeout}
	}
	if status_code != 200 {
		return Job_Result{id = job.id, kind = .Http_Error, status = status_code}
	}

	is_chunked := false
	for i := 1; i < len(header_lines); i += 1 {
		lower := strings.to_lower(header_lines[i])
		if strings.has_prefix(lower, "transfer-encoding:") && strings.contains(lower, "chunked") {
			is_chunked = true
		}
		delete(lower)
	}

	raw_body := response[body_start:]
	body_slice := raw_body
	decoded: []u8
	if is_chunked {
		ok: bool
		decoded, ok = decode_chunked(raw_body)
		if !ok {
			return Job_Result{id = job.id, kind = .Timeout}
		}
		body_slice = decoded
	}
	defer if is_chunked {
		delete(decoded)
	}

	val_str := strings.trim_space(string(body_slice))
	val, val_ok := strconv.parse_i64(val_str)
	if !val_ok {
		return Job_Result{id = job.id, kind = .Timeout}
	}
	return Job_Result{id = job.id, kind = .Ok, value = val}
}

worker_proc :: proc(t: ^thread.Thread) {
	shared := cast(^Shared_State)t.data
	for {
		idx := sync.atomic_add(&shared.next_index, 1)
		if idx >= len(shared.jobs) {
			break
		}
		shared.results[idx] = execute_job(shared.endpoint, shared.host_header, shared.jobs[idx])
	}
}

run_jobs :: proc(endpoint: net.Endpoint, host_header: string, jobs: []Job, concurrency: int) -> []Job_Result {
	results := make([]Job_Result, len(jobs))
	shared := Shared_State{
		endpoint    = endpoint,
		host_header = host_header,
		jobs        = jobs,
		results     = results,
		next_index  = 0,
	}

	worker_count := min(concurrency, len(jobs))
	threads := make([]^thread.Thread, worker_count)
	defer delete(threads)

	for i := 0; i < worker_count; i += 1 {
		t := thread.create(worker_proc)
		t.data = &shared
		threads[i] = t
		thread.start(t)
	}
	for t in threads {
		thread.join(t)
		thread.destroy(t)
	}

	slice.sort_by(results, proc(a, b: Job_Result) -> bool {
		return a.id < b.id
	})
	return results
}

main :: proc() {
	if len(os.args) < 3 {
		fmt.eprintln("Usage: program <base_url> <jobs_file> <concurrency>")
		os.exit(1)
	}

	base_url := os.args[1]
	jobs_path := os.args[2]
	concurrency := 4
	if len(os.args) > 3 {
		if parsed, ok := strconv.parse_int(os.args[3]); ok && parsed > 0 {
			concurrency = parsed
		}
	}

	stripped := strings.trim_prefix(base_url, "http://")
	if slash := strings.index_byte(stripped, '/'); slash >= 0 {
		stripped = stripped[:slash]
	}
	host_port := stripped
	if strings.index_byte(host_port, ':') < 0 {
		host_port = fmt.tprintf("%s:80", host_port)
	}

	endpoint, ep_err := net.resolve_ip4(host_port)
	if ep_err != nil {
		fmt.eprintf("Failed to resolve %s\n", host_port)
		os.exit(1)
	}

	data, read_err := os.read_entire_file(jobs_path, context.allocator)
	if read_err != nil {
		fmt.eprintf("Failed to read %s\n", jobs_path)
		os.exit(1)
	}
	defer delete(data)

	jobs := make([dynamic]Job)
	defer delete(jobs)
	lines := strings.split_lines(string(data))
	defer delete(lines)
	for raw in lines {
		line := strings.trim_space(raw)
		if len(line) == 0 || strings.has_prefix(line, "#") {
			continue
		}
		parts := strings.fields(line)
		if len(parts) >= 2 {
			if timeout_ms, tok := strconv.parse_i64(parts[1]); tok {
				append(&jobs, Job{id = parts[0], timeout_ms = timeout_ms})
			}
		}
		delete(parts)
	}

	results := run_jobs(endpoint, host_port, jobs[:], concurrency)
	defer delete(results)

	completed := 0
	failed := 0
	checksum: i64 = 0
	for r in results {
		switch r.kind {
		case .Ok:
			completed += 1
			checksum += r.value
			fmt.printf("%s ok %d\n", r.id, r.value)
		case .Http_Error:
			failed += 1
			fmt.printf("%s http_error %d\n", r.id, r.status)
		case .Timeout:
			failed += 1
			fmt.printf("%s timeout\n", r.id)
		}
	}
	fmt.printf("completed %d failed %d checksum %d\n", completed, failed, checksum)
}
