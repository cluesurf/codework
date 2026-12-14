use bytes;
use errors;
use fmt;
use fs;
use io;
use net;
use net::ip;
use net::tcp;
use os;
use sort;
use strconv;
use strings;
use time;
use unix::poll;

type job_input = struct {
	id: str,
	timeout_ms: i64,
};

type outcome_kind = enum {
	OK,
	HTTP_ERROR,
	TIMEOUT,
};

type job_result = struct {
	id: str,
	kind: outcome_kind,
	detail: i64,
};

type slot_state = enum {
	IDLE,
	WRITE,
	READ,
};

type conn_slot = struct {
	state: slot_state,
	job_index: size,
	sock: net::socket,
	deadline: time::instant,
	req: []u8,
	sent: size,
	resp: []u8,
};

fn is_space_byte(b: u8) bool = {
	return b == 0x20u8 || b == 0x09u8 || b == 0x0Au8 || b == 0x0Du8 || b == 0x0Bu8 || b == 0x0Cu8;
};

fn to_lower_ascii(b: u8) u8 = {
	if (b >= 0x41u8 && b <= 0x5Au8) {
		return b + 32u8;
	};
	return b;
};

fn percent_encode(src: []u8) []u8 = {
	const hex: str = "0123456789ABCDEF";
	const hex_bytes = strings::toutf8(hex);
	let out: []u8 = [];
	for (let i = 0z; i < len(src); i += 1) {
		const c = src[i];
		const safe = (c >= 0x41u8 && c <= 0x5Au8) ||
			(c >= 0x61u8 && c <= 0x7Au8) ||
			(c >= 0x30u8 && c <= 0x39u8) ||
			c == 0x2Du8 || c == 0x5Fu8 || c == 0x2Eu8 || c == 0x7Eu8;
		if (safe) {
			append(out, c)!;
		} else {
			append(out, 0x25u8)!;
			append(out, hex_bytes[(c >> 4) & 0x0Fu8])!;
			append(out, hex_bytes[c & 0x0Fu8])!;
		};
	};
	return out;
};

fn contains_ignore_case(hay: []u8, needle_str: str) bool = {
	const needle = strings::toutf8(needle_str);
	if (len(needle) == 0) {
		return true;
	};
	if (len(needle) > len(hay)) {
		return false;
	};
	for (let i = 0z; i + len(needle) <= len(hay); i += 1) {
		let ok = true;
		for (let j = 0z; j < len(needle); j += 1) {
			if (to_lower_ascii(hay[i + j]) != to_lower_ascii(needle[j])) {
				ok = false;
				break;
			};
		};
		if (ok) {
			return true;
		};
	};
	return false;
};

fn header_is_chunked(headers: []u8) bool = {
	let i = 0z;
	for (i < len(headers)) {
		const start = i;
		for (i < len(headers) && headers[i] != 0x0Au8) {
			i += 1;
		};
		let end = i;
		if (i < len(headers) && headers[i] == 0x0Au8) {
			i += 1;
		};
		if (end > start && headers[end - 1] == 0x0Du8) {
			end -= 1;
		};
		const line = headers[start..end];
		let colon = len(line);
		for (let k = 0z; k < len(line); k += 1) {
			if (line[k] == 0x3Au8) {
				colon = k;
				break;
			};
		};
		if (colon < len(line)) {
			const key = line[..colon];
			const target = strings::toutf8("transfer-encoding");
			if (len(key) == len(target)) {
				let match_key = true;
				for (let k = 0z; k < len(key); k += 1) {
					if (to_lower_ascii(key[k]) != target[k]) {
						match_key = false;
						break;
					};
				};
				if (match_key && contains_ignore_case(line[colon + 1..], "chunked")) {
					return true;
				};
			};
		};
	};
	return false;
};

fn decode_chunked(raw: []u8) ([]u8 | void) = {
	let decoded: []u8 = [];
	let pos = 0z;
	for (pos < len(raw)) {
		let crlf = pos;
		let found = false;
		for (crlf + 1 < len(raw)) {
			if (raw[crlf] == 0x0Du8 && raw[crlf + 1] == 0x0Au8) {
				found = true;
				break;
			};
			crlf += 1;
		};
		if (!found) {
			free(decoded);
			return void;
		};
		let size_slice = raw[pos..crlf];
		for (let k = 0z; k < len(size_slice); k += 1) {
			if (size_slice[k] == 0x3Bu8) {
				size_slice = size_slice[..k];
				break;
			};
		};
		const size_str = match (strings::fromutf8(size_slice)) {
		case let s: str =>
			yield strings::trim(s);
		case =>
			free(decoded);
			return void;
		};
		const chunk_size = match (strconv::stoz(size_str, strconv::base::HEX)) {
		case let z: size =>
			yield z;
		case =>
			free(decoded);
			return void;
		};
		pos = crlf + 2;
		if (chunk_size == 0) {
			return decoded;
		};
		if (pos + chunk_size > len(raw)) {
			free(decoded);
			return void;
		};
		append(decoded, raw[pos..pos + chunk_size]...)!;
		pos += chunk_size;
		if (pos + 2 <= len(raw) && raw[pos] == 0x0Du8 && raw[pos + 1] == 0x0Au8) {
			pos += 2;
		};
	};
	return decoded;
};

fn finish_response(job: job_input, resp: []u8) job_result = {
	let hdr_end = 0z;
	let body_start = 0z;
	let found_sep = false;

	for (let i = 0z; i + 3 < len(resp); i += 1) {
		if (resp[i] == 0x0Du8 && resp[i + 1] == 0x0Au8 && resp[i + 2] == 0x0Du8 && resp[i + 3] == 0x0Au8) {
			hdr_end = i;
			body_start = i + 4;
			found_sep = true;
			break;
		};
	};
	if (!found_sep) {
		for (let i = 0z; i + 1 < len(resp); i += 1) {
			if (resp[i] == 0x0Au8 && resp[i + 1] == 0x0Au8) {
				hdr_end = i;
				body_start = i + 2;
				found_sep = true;
				break;
			};
		};
	};
	if (!found_sep) {
		return job_result { id = job.id, kind = outcome_kind::TIMEOUT, detail = 0 };
	};

	const headers = resp[..hdr_end];
	let sp1 = 0z;
	for (sp1 < len(headers) && headers[sp1] != 0x20u8) {
		sp1 += 1;
	};
	if (sp1 >= len(headers)) {
		return job_result { id = job.id, kind = outcome_kind::TIMEOUT, detail = 0 };
	};
	for (sp1 < len(headers) && headers[sp1] == 0x20u8) {
		sp1 += 1;
	};
	let status_end = sp1;
	for (status_end < len(headers) && headers[status_end] >= 0x30u8 && headers[status_end] <= 0x39u8) {
		status_end += 1;
	};
	if (status_end == sp1) {
		return job_result { id = job.id, kind = outcome_kind::TIMEOUT, detail = 0 };
	};
	const status_str = match (strings::fromutf8(headers[sp1..status_end])) {
	case let s: str =>
		yield s;
	case =>
		return job_result { id = job.id, kind = outcome_kind::TIMEOUT, detail = 0 };
	};
	const status_code = match (strconv::stoi64(status_str)) {
	case let c: i64 =>
		yield c;
	case =>
		return job_result { id = job.id, kind = outcome_kind::TIMEOUT, detail = 0 };
	};
	if (status_code != 200) {
		return job_result { id = job.id, kind = outcome_kind::HTTP_ERROR, detail = status_code };
	};

	let body = resp[body_start..];
	let decoded_opt: ([]u8 | void) = void;
	if (header_is_chunked(headers)) {
		decoded_opt = decode_chunked(body);
		match (decoded_opt) {
		case let d: []u8 =>
			body = d;
		case void =>
			return job_result { id = job.id, kind = outcome_kind::TIMEOUT, detail = 0 };
		};
	};
	defer match (decoded_opt) {
	case let d: []u8 =>
		free(d);
	case void =>
		void;
	};

	let bstart = 0z;
	for (bstart < len(body) && is_space_byte(body[bstart])) {
		bstart += 1;
	};
	let bend = len(body);
	for (bend > bstart && is_space_byte(body[bend - 1])) {
		bend -= 1;
	};
	if (bend <= bstart) {
		return job_result { id = job.id, kind = outcome_kind::TIMEOUT, detail = 0 };
	};

	const val_str = match (strings::fromutf8(body[bstart..bend])) {
	case let s: str =>
		yield s;
	case =>
		return job_result { id = job.id, kind = outcome_kind::TIMEOUT, detail = 0 };
	};
	const val = match (strconv::stoi64(val_str)) {
	case let v: i64 =>
		yield v;
	case =>
		return job_result { id = job.id, kind = outcome_kind::TIMEOUT, detail = 0 };
	};
	return job_result { id = job.id, kind = outcome_kind::OK, detail = val };
};

fn parse_endpoint(base_url: str) (ip::addr, u16, str, str) = {
	let rest = base_url;
	if (strings::hasprefix(rest, "http://")) {
		rest = strings::sub(rest, 7);
	};

	let authority = rest;
	let base_path: str = "";
	match (strings::index(rest, "/")) {
	case let idx: size =>
		authority = strings::sub(rest, 0, idx);
		base_path = strings::rtrim(strings::sub(rest, idx), '/');
	case void =>
		void;
	};

	let host = authority;
	let port: u16 = 80;
	if (strings::hasprefix(authority, "[")) {
		match (strings::index(authority, "]:")) {
		case let idx: size =>
			host = strings::sub(authority, 1, idx);
			const port_str = strings::sub(authority, idx + 2);
			port = match (strconv::stou16(port_str)) {
			case let p: u16 =>
				yield p;
			case =>
				fmt::errorfln("Invalid port in {}", base_url)!;
				os::exit(1);
			};
		case void =>
			if (strings::hassuffix(authority, "]")) {
				host = strings::sub(authority, 1, len(authority) - 1);
			};
		};
	} else {
		match (strings::rindex(authority, ":")) {
		case let idx: size =>
			host = strings::sub(authority, 0, idx);
			const port_str = strings::sub(authority, idx + 1);
			port = match (strconv::stou16(port_str)) {
			case let p: u16 =>
				yield p;
			case =>
				fmt::errorfln("Invalid port in {}", base_url)!;
				os::exit(1);
			};
		case void =>
			void;
		};
	};

	const addr = if (host == "localhost") {
		yield ip::parse("127.0.0.1")!;
	} else {
		yield match (ip::parse(host)) {
		case let a: ip::addr =>
			yield a;
		case =>
			fmt::errorfln("Invalid host IP {}", host)!;
			os::exit(1);
		};
	};

	return (addr, port, authority, base_path);
};

fn cmp_results(a: const *opaque, b: const *opaque) int = {
	const ra = a: const *job_result;
	const rb = b: const *job_result;
	return strings::compare(ra.id, rb.id);
};

fn close_slot(slot: *conn_slot) void = {
	io::close(slot.sock): void;
	free(slot.req);
	free(slot.resp);
	slot.req = [];
	slot.resp = [];
	slot.sent = 0;
	slot.state = slot_state::IDLE;
};

export fn main() void = {
	if (len(os::args) < 4) {
		fmt::errorln("Usage: program <base_url> <jobs_file> <concurrency>")!;
		os::exit(1);
	};

	const (addr, port, authority, base_path) = parse_endpoint(os::args[1]);
	const jobs_path = os::args[2];
	let concurrency = match (strconv::stoz(os::args[3])) {
	case let c: size =>
		yield c;
	case =>
		yield 1z;
	};
	if (concurrency < 1) {
		concurrency = 1;
	};

	const fh = match (os::open(jobs_path)) {
	case let f: io::file =>
		yield f;
	case =>
		fmt::errorfln("Failed to open {}", jobs_path)!;
		os::exit(1);
	};
	const content = io::drain(fh)!;
	io::close(fh)!;
	defer free(content);

	let jobs: []job_input = [];
	defer free(jobs);

	let i = 0z;
	for (i < len(content)) {
		let start = i;
		for (i < len(content) && content[i] != 0x0Au8) {
			i += 1;
		};
		let end = i;
		if (i < len(content) && content[i] == 0x0Au8) {
			i += 1;
		};
		for (start < end && is_space_byte(content[start])) {
			start += 1;
		};
		for (end > start && is_space_byte(content[end - 1])) {
			end -= 1;
		};
		if (start == end || content[start] == 0x23u8) {
			continue;
		};

		let id_end = start;
		for (id_end < end && !is_space_byte(content[id_end])) {
			id_end += 1;
		};
		let t_start = id_end;
		for (t_start < end && is_space_byte(content[t_start])) {
			t_start += 1;
		};
		if (t_start >= end) {
			continue;
		};
		let t_end = t_start;
		for (t_end < end && !is_space_byte(content[t_end])) {
			t_end += 1;
		};

		const id_str = strings::fromutf8(content[start..id_end])!;
		const t_str = strings::fromutf8(content[t_start..t_end])!;
		const timeout_ms = strconv::stoi64(t_str)!;
		append(jobs, job_input { id = id_str, timeout_ms = timeout_ms })!;
	};

	let results: []job_result = alloc([job_result {
		id = "",
		kind = outcome_kind::TIMEOUT,
		detail = 0,
	}...], len(jobs))!;
	defer free(results);

	if (len(jobs) > 0) {
		const slot_count = if (concurrency < len(jobs)) concurrency else len(jobs);
		let slots: []conn_slot = alloc([conn_slot {
			state = slot_state::IDLE,
			job_index = 0,
			sock = 0: io::file,
			deadline = time::instant { sec = 0, nsec = 0 },
			req = [],
			sent = 0,
			resp = [],
		}...], slot_count)!;
		defer free(slots);

		let next_job = 0z;
		let active = 0z;

		for (next_job < len(jobs) || active > 0) {
			for (let s = 0z; s < slot_count && next_job < len(jobs); s += 1) {
				if (slots[s].state != slot_state::IDLE) {
					continue;
				};
				const idx = next_job;
				next_job += 1;
				const job = jobs[idx];
				if (job.timeout_ms <= 0) {
					results[idx] = job_result {
						id = job.id,
						kind = outcome_kind::TIMEOUT,
						detail = 0,
					};
					continue;
				};
				const deadline = time::add(
					time::now(time::clock::MONOTONIC),
					(job.timeout_ms: time::duration) * time::MILLISECOND,
				);
				const sock = match (tcp::connect(addr, port)) {
				case let sk: net::socket =>
					yield sk;
				case =>
					results[idx] = job_result {
						id = job.id,
						kind = outcome_kind::TIMEOUT,
						detail = 0,
					};
					continue;
				};
				const flags = match (os::getflags(sock)) {
				case let fl: fs::flag =>
					yield fl;
				case =>
					io::close(sock): void;
					results[idx] = job_result {
						id = job.id,
						kind = outcome_kind::TIMEOUT,
						detail = 0,
					};
					continue;
				};
				os::setflags(sock, flags | fs::flag::NONBLOCK): void;

				const enc_bytes = percent_encode(strings::toutf8(job.id));
				defer free(enc_bytes);
				const enc_str = strings::fromutf8(enc_bytes)!;
				const req_str = fmt::asprintf(
					"GET {}/job/{} HTTP/1.1\r\nHost: {}\r\nConnection: close\r\n\r\n",
					base_path,
					enc_str,
					authority,
				)!;

				slots[s] = conn_slot {
					state = slot_state::WRITE,
					job_index = idx,
					sock = sock,
					deadline = deadline,
					req = strings::toutf8(req_str),
					sent = 0,
					resp = [],
				};
				active += 1;
			};

			if (active == 0) {
				continue;
			};

			const now = time::now(time::clock::MONOTONIC);
			let min_wait: time::duration = 1000 * time::MILLISECOND;
			let fds: []poll::pollfd = [];
			let fd_slots: []size = [];

			for (let s = 0z; s < slot_count; s += 1) {
				if (slots[s].state == slot_state::IDLE) {
					continue;
				};
				const rem = time::diff(now, slots[s].deadline);
				if (rem <= 0) {
					const idx = slots[s].job_index;
					results[idx] = job_result {
						id = jobs[idx].id,
						kind = outcome_kind::TIMEOUT,
						detail = 0,
					};
					close_slot(&slots[s]);
					active -= 1;
					continue;
				};
				if (rem < min_wait) {
					min_wait = rem;
				};
				const ev: i16 = if (slots[s].state == slot_state::WRITE)
					poll::event::POLLOUT: i16
				else
					poll::event::POLLIN: i16;
				append(fds, poll::pollfd {
					fd = slots[s].sock,
					events = ev,
					revents = 0,
				})!;
				append(fd_slots, s)!;
			};

			if (len(fds) == 0) {
				free(fds);
				free(fd_slots);
				continue;
			};

			if (min_wait < time::MILLISECOND) {
				min_wait = time::MILLISECOND;
			};
			poll::poll(fds, min_wait): void;

			const after = time::now(time::clock::MONOTONIC);
			let buf: [4096]u8 = [0...];

			for (let k = 0z; k < len(fds); k += 1) {
				const s = fd_slots[k];
				const idx = slots[s].job_index;
				if (time::diff(after, slots[s].deadline) <= 0) {
					results[idx] = job_result {
						id = jobs[idx].id,
						kind = outcome_kind::TIMEOUT,
						detail = 0,
					};
					close_slot(&slots[s]);
					active -= 1;
					continue;
				};

				const rev = fds[k].revents;
				if (rev == 0) {
					continue;
				};

				if (slots[s].state == slot_state::WRITE) {
					if ((rev & (poll::event::POLLERR: i16 | poll::event::POLLHUP: i16)) != 0) {
						results[idx] = job_result {
							id = jobs[idx].id,
							kind = outcome_kind::TIMEOUT,
							detail = 0,
						};
						close_slot(&slots[s]);
						active -= 1;
						continue;
					};
					if ((rev & poll::event::POLLOUT: i16) != 0) {
						match (io::write(slots[s].sock, slots[s].req[slots[s].sent..])) {
						case let n: size =>
							slots[s].sent += n;
							if (slots[s].sent >= len(slots[s].req)) {
								slots[s].state = slot_state::READ;
							};
						case errors::again =>
							void;
						case =>
							results[idx] = job_result {
								id = jobs[idx].id,
								kind = outcome_kind::TIMEOUT,
								detail = 0,
							};
							close_slot(&slots[s]);
							active -= 1;
						};
					};
				} else if (slots[s].state == slot_state::READ) {
					if ((rev & (poll::event::POLLIN: i16 | poll::event::POLLHUP: i16)) != 0) {
						let done_reading = false;
						for (true) {
							match (io::read(slots[s].sock, buf[..])) {
							case let n: size =>
								if (n == 0) {
									done_reading = true;
									break;
								};
								append(slots[s].resp, buf[..n]...)!;
							case io::EOF =>
								done_reading = true;
								break;
							case errors::again =>
								break;
							case =>
								results[idx] = job_result {
									id = jobs[idx].id,
									kind = outcome_kind::TIMEOUT,
									detail = 0,
								};
								close_slot(&slots[s]);
								active -= 1;
								done_reading = false;
								break;
							};
						};
						if (done_reading) {
							results[idx] = finish_response(jobs[idx], slots[s].resp);
							close_slot(&slots[s]);
							active -= 1;
						};
					} else if ((rev & poll::event::POLLERR: i16) != 0) {
						results[idx] = job_result {
							id = jobs[idx].id,
							kind = outcome_kind::TIMEOUT,
							detail = 0,
						};
						close_slot(&slots[s]);
						active -= 1;
					};
				};
			};

			free(fds);
			free(fd_slots);
		};

		sort::sort(results: []opaque, size(job_result), &cmp_results);
	};

	let completed = 0z;
	let failed = 0z;
	let checksum: i64 = 0;

	for (let k = 0z; k < len(results); k += 1) {
		switch (results[k].kind) {
		case outcome_kind::OK =>
			completed += 1;
			checksum += results[k].detail;
			fmt::printfln("{} ok {}", results[k].id, results[k].detail)!;
		case outcome_kind::HTTP_ERROR =>
			failed += 1;
			fmt::printfln("{} http_error {}", results[k].id, results[k].detail)!;
		case outcome_kind::TIMEOUT =>
			failed += 1;
			fmt::printfln("{} timeout", results[k].id)!;
		};
	};
	fmt::printfln("completed {} failed {} checksum {}", completed, failed, checksum)!;
};
