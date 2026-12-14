module main;

import std::io;
import std::io::file;
import std::core::mem;
import std::core::string;
import std::net::tcp;
import std::thread;
import std::time;

struct PollFd
{
	CInt fd;
	short events;
	short revents;
}

extern fn CInt poll(PollFd* fds, ulong nfds, CInt timeout);

const short POLLIN_FLAG = 1;
const short POLLOUT_FLAG = 4;
const short POLLERR_FLAG = 8;
const short POLLHUP_FLAG = 16;

struct Job
{
	String id;
	long timeout_ms;
}

enum OutcomeKind
{
	OUTCOME_OK,
	OUTCOME_HTTP_ERROR,
	OUTCOME_TIMEOUT
}

struct JobResult
{
	String id;
	OutcomeKind kind;
	long detail;
}

struct Shared
{
	String host;
	int port;
	String host_header;
	String base_path;
	Job* jobs;
	usz job_count;
	JobResult* results;
	Mutex lock;
	usz next_index;
}

fn long now_ms()
{
	return (long)clock::now() / 1_000_000;
}

fn bool is_space(char c)
{
	return c == ' ' || c == '\t' || c == '\n' || c == '\r' || c == '\v' || c == '\f';
}

fn char to_lower_ascii(char c)
{
	return (c >= 'A' && c <= 'Z') ? (char)(c + 32) : c;
}

fn String percent_encode(String src)
{
	String hex = "0123456789ABCDEF";
	usz cap = src.len * 3 + 1;
	char* buf = mem::alloc_array(char, cap).ptr;
	usz out = 0;
	for (usz i = 0; i < src.len; i++)
	{
		char c = src[i];
		bool safe = (c >= 'A' && c <= 'Z') ||
			(c >= 'a' && c <= 'z') ||
			(c >= '0' && c <= '9') ||
			c == '-' || c == '_' || c == '.' || c == '~';
		if (safe)
		{
			buf[out++] = c;
		}
		else
		{
			buf[out++] = '%';
			buf[out++] = hex[(usz)((c >> 4) & 0x0F)];
			buf[out++] = hex[(usz)(c & 0x0F)];
		}
	}
	return (String)buf[:out];
}

fn bool contains_ignore_case(char[] hay, String needle)
{
	if (needle.len == 0) return true;
	if (needle.len > hay.len) return false;
	for (usz i = 0; i + needle.len <= hay.len; i++)
	{
		bool matched = true;
		for (usz j = 0; j < needle.len; j++)
		{
			if (to_lower_ascii(hay[i + j]) != to_lower_ascii(needle[j]))
			{
				matched = false;
				break;
			}
		}
		if (matched) return true;
	}
	return false;
}

fn bool header_contains_chunked(char[] headers)
{
	usz i = 0;
	while (i < headers.len)
	{
		usz start = i;
		while (i < headers.len && headers[i] != '\n') i++;
		usz end = i;
		if (i < headers.len && headers[i] == '\n') i++;
		if (end > start && headers[end - 1] == '\r') end--;

		usz colon = end;
		for (usz k = start; k < end; k++)
		{
			if (headers[k] == ':')
			{
				colon = k;
				break;
			}
		}
		if (colon >= end) continue;
		String key = "transfer-encoding";
		if (colon - start == key.len)
		{
			bool match = true;
			for (usz k = 0; k < key.len; k++)
			{
				if (to_lower_ascii(headers[start + k]) != key[k])
				{
					match = false;
					break;
				}
			}
			if (match && contains_ignore_case(headers[colon + 1..end - 1], "chunked"))
			{
				return true;
			}
		}
	}
	return false;
}

fn bool parse_hex_usz(char[] s, usz* out)
{
	usz start = 0;
	while (start < s.len && (s[start] == ' ' || s[start] == '\t')) start++;
	usz end = s.len;
	while (end > start && (s[end - 1] == ' ' || s[end - 1] == '\t')) end--;
	if (end <= start) return false;

	usz val = 0;
	for (usz i = start; i < end; i++)
	{
		char c = s[i];
		usz d = 0;
		if (c >= '0' && c <= '9')
		{
			d = (usz)(c - '0');
		}
		else if (c >= 'a' && c <= 'f')
		{
			d = (usz)(c - 'a') + 10;
		}
		else if (c >= 'A' && c <= 'F')
		{
			d = (usz)(c - 'A') + 10;
		}
		else
		{
			return false;
		}
		val = val * 16 + d;
	}
	*out = val;
	return true;
}

fn bool decode_chunked(char[] raw, char[]* out_buf)
{
	char* decoded = mem::alloc_array(char, raw.len + 1).ptr;
	usz dlen = 0;
	usz pos = 0;
	while (pos < raw.len)
	{
		usz crlf = pos;
		bool found = false;
		while (crlf + 1 < raw.len)
		{
			if (raw[crlf] == '\r' && raw[crlf + 1] == '\n')
			{
				found = true;
				break;
			}
			crlf++;
		}
		if (!found)
		{
			mem::free(decoded);
			return false;
		}
		usz size_end = crlf;
		for (usz k = pos; k < crlf; k++)
		{
			if (raw[k] == ';')
			{
				size_end = k;
				break;
			}
		}
		usz chunk_size = 0;
		if (size_end <= pos || !parse_hex_usz(raw[pos..size_end - 1], &chunk_size))
		{
			mem::free(decoded);
			return false;
		}
		pos = crlf + 2;
		if (chunk_size == 0)
		{
			*out_buf = decoded[:dlen];
			return true;
		}
		if (pos + chunk_size > raw.len)
		{
			mem::free(decoded);
			return false;
		}
		for (usz k = 0; k < chunk_size; k++)
		{
			decoded[dlen + k] = raw[pos + k];
		}
		dlen += chunk_size;
		pos += chunk_size;
		if (pos + 2 <= raw.len && raw[pos] == '\r' && raw[pos + 1] == '\n')
		{
			pos += 2;
		}
	}
	*out_buf = decoded[:dlen];
	return true;
}

fn bool parse_long_strict(char[] s, long* out)
{
	if (s.len == 0) return false;
	usz i = 0;
	bool neg = false;
	if (s[0] == '-')
	{
		neg = true;
		i = 1;
	}
	else if (s[0] == '+')
	{
		i = 1;
	}
	if (i >= s.len) return false;
	long val = 0;
	while (i < s.len)
	{
		char c = s[i];
		if (c < '0' || c > '9') return false;
		val = val * 10 + (long)(c - '0');
		i++;
	}
	*out = neg ? -val : val;
	return true;
}

fn void execute_job(Shared* shared, Job* job, JobResult* out)
{
	out.id = job.id;
	out.kind = OutcomeKind.OUTCOME_TIMEOUT;
	out.detail = 0;

	long deadline = now_ms() + job.timeout_ms;
	long rem = deadline - now_ms();
	if (rem <= 0) return;

	TcpSocket? sock_res = tcp::connect(shared.host, shared.port, (Duration)(rem * 1000));
	if (catch err = sock_res) return;
	TcpSocket sock = sock_res;
	defer (void)sock.close();

	CInt raw_fd = *(CInt*)&sock;

	String encoded_id = percent_encode(job.id);
	defer mem::free(encoded_id.ptr);

	String req = string::format(
		mem,
		"GET %s/job/%s HTTP/1.1\r\nHost: %s\r\nConnection: close\r\n\r\n",
		shared.base_path,
		encoded_id,
		shared.host_header
	);
	defer mem::free(req.ptr);

	usz sent = 0;
	while (sent < req.len)
	{
		rem = deadline - now_ms();
		if (rem <= 0) return;
		PollFd pfd = { raw_fd, POLLOUT_FLAG, 0 };
		CInt ready = poll(&pfd, 1, (CInt)rem);
		if (ready <= 0) return;
		if ((pfd.revents & (POLLERR_FLAG | POLLHUP_FLAG)) != 0) return;
		usz? w_res = sock.write(req[sent..req.len - 1]);
		if (catch err = w_res) return;
		if (w_res == 0) return;
		sent += w_res;
	}

	usz resp_cap = 1024;
	usz resp_len = 0;
	char* resp = mem::alloc_array(char, resp_cap).ptr;
	defer mem::free(resp);

	char[4096] chunk;
	while (true)
	{
		rem = deadline - now_ms();
		if (rem <= 0) return;
		PollFd pfd = { raw_fd, POLLIN_FLAG, 0 };
		CInt ready = poll(&pfd, 1, (CInt)rem);
		if (ready <= 0) return;
		usz? r_res = sock.read(chunk[..]);
		if (catch err = r_res)
		{
			if (err == io::EOF) break;
			return;
		}
		usz n = r_res;
		if (n == 0) break;
		if (resp_len + n > resp_cap)
		{
			while (resp_len + n > resp_cap) resp_cap *= 2;
			char* next = mem::alloc_array(char, resp_cap).ptr;
			for (usz k = 0; k < resp_len; k++) next[k] = resp[k];
			mem::free(resp);
			resp = next;
		}
		for (usz k = 0; k < n; k++) resp[resp_len + k] = chunk[k];
		resp_len += n;
	}

	usz hdr_end = 0;
	usz body_start = 0;
	bool found_sep = false;
	for (usz i = 0; i + 3 < resp_len; i++)
	{
		if (resp[i] == '\r' && resp[i + 1] == '\n' && resp[i + 2] == '\r' && resp[i + 3] == '\n')
		{
			hdr_end = i;
			body_start = i + 4;
			found_sep = true;
			break;
		}
	}
	if (!found_sep)
	{
		for (usz i = 0; i + 1 < resp_len; i++)
		{
			if (resp[i] == '\n' && resp[i + 1] == '\n')
			{
				hdr_end = i;
				body_start = i + 2;
				found_sep = true;
				break;
			}
		}
	}
	if (!found_sep || hdr_end == 0) return;

	usz sp1 = 0;
	while (sp1 < hdr_end && resp[sp1] != ' ') sp1++;
	while (sp1 < hdr_end && resp[sp1] == ' ') sp1++;
	usz status_end = sp1;
	while (status_end < hdr_end && resp[status_end] >= '0' && resp[status_end] <= '9') status_end++;
	if (status_end <= sp1) return;

	long status_code = 0;
	if (!parse_long_strict(resp[sp1..status_end - 1], &status_code) || status_code <= 0) return;
	if (status_code != 200)
	{
		out.kind = OutcomeKind.OUTCOME_HTTP_ERROR;
		out.detail = status_code;
		return;
	}

	char[] body = {};
	if (resp_len > body_start) body = resp[body_start..resp_len - 1];
	char[] decoded_buf = {};
	bool has_decoded = false;
	if (header_contains_chunked(resp[0..hdr_end - 1]))
	{
		if (!decode_chunked(body, &decoded_buf)) return;
		body = decoded_buf;
		has_decoded = true;
	}
	defer if (has_decoded && decoded_buf.ptr != null) mem::free(decoded_buf.ptr);

	usz bstart = 0;
	while (bstart < body.len && is_space(body[bstart])) bstart++;
	usz bend = body.len;
	while (bend > bstart && is_space(body[bend - 1])) bend--;
	if (bend <= bstart) return;

	long value = 0;
	if (parse_long_strict(body[bstart..bend - 1], &value))
	{
		out.kind = OutcomeKind.OUTCOME_OK;
		out.detail = value;
	}
}

fn int worker_main(void* arg)
{
	Shared* shared = (Shared*)arg;
	while (true)
	{
		shared.lock.lock();
		usz idx = shared.next_index;
		if (idx < shared.job_count)
		{
			shared.next_index++;
		}
		shared.lock.unlock();

		if (idx >= shared.job_count) break;
		execute_job(shared, &shared.jobs[idx], &shared.results[idx]);
	}
	return 0;
}

fn int compare_strings(String a, String b)
{
	usz min_len = a.len < b.len ? a.len : b.len;
	for (usz i = 0; i < min_len; i++)
	{
		if (a[i] < b[i]) return -1;
		if (a[i] > b[i]) return 1;
	}
	if (a.len < b.len) return -1;
	if (a.len > b.len) return 1;
	return 0;
}

fn void sort_results(JobResult[] arr, isz lo, isz hi)
{
	if (lo >= hi) return;
	JobResult pivot = arr[(usz)(lo + (hi - lo) / 2)];
	isz i = lo - 1;
	isz j = hi + 1;
	while (true)
	{
		do { i++; } while (compare_strings(arr[(usz)i].id, pivot.id) < 0);
		do { j--; } while (compare_strings(arr[(usz)j].id, pivot.id) > 0);
		if (i >= j) break;
		JobResult tmp = arr[(usz)i];
		arr[(usz)i] = arr[(usz)j];
		arr[(usz)j] = tmp;
	}
	sort_results(arr, lo, j);
	sort_results(arr, j + 1, hi);
}

fn char[]? read_all_bytes(String path)
{
	File fh = file::open(path, "rb")!;
	defer (void)fh.close();

	usz cap = 4096;
	usz len = 0;
	char* buf = mem::alloc_array(char, cap).ptr;
	while (true)
	{
		if (len == cap)
		{
			usz next_cap = cap * 2;
			char* next = mem::alloc_array(char, next_cap).ptr;
			for (usz i = 0; i < len; i++) next[i] = buf[i];
			mem::free(buf);
			buf = next;
			cap = next_cap;
		}
		usz? n_res = fh.read(buf[len..cap - 1]);
		if (catch err = n_res)
		{
			if (err == io::EOF) break;
			mem::free(buf);
			return err?;
		}
		if (n_res == 0) break;
		len += n_res;
	}
	return buf[:len];
}

fn bool str_eq(String a, String b)
{
	if (a.len != b.len) return false;
	for (usz i = 0; i < a.len; i++)
	{
		if (a[i] != b[i]) return false;
	}
	return true;
}

fn void parse_base_url(String base_url, Shared* shared)
{
	usz start = 0;
	if (base_url.len >= 7 && str_eq(base_url[0..6], "http://"))
	{
		start = 7;
	}
	usz slash = base_url.len;
	for (usz i = start; i < base_url.len; i++)
	{
		if (base_url[i] == '/')
		{
			slash = i;
			break;
		}
	}
	String authority = slash > start ? base_url[start..slash - 1] : "";
	shared.host_header = authority;

	if (slash < base_url.len)
	{
		usz path_end = base_url.len;
		while (path_end > slash && base_url[path_end - 1] == '/') path_end--;
		shared.base_path = path_end > slash ? base_url[slash..path_end - 1] : "";
	}
	else
	{
		shared.base_path = "";
	}

	usz colon = authority.len;
	if (authority.len > 0 && authority[0] == '[')
	{
		for (usz i = 1; i + 1 < authority.len; i++)
		{
			if (authority[i] == ']' && authority[i + 1] == ':')
			{
				shared.host = authority[1..i - 1];
				colon = i + 1;
				break;
			}
		}
		if (colon == authority.len)
		{
			usz end = authority.len;
			if (authority[end - 1] == ']') end--;
			shared.host = end > 1 ? authority[1..end - 1] : "";
			shared.port = 80;
			return;
		}
	}
	else
	{
		for (usz i = authority.len; i > 0; i--)
		{
			if (authority[i - 1] == ':')
			{
				colon = i - 1;
				shared.host = colon > 0 ? authority[0..colon - 1] : "";
				break;
			}
		}
	}

	if (colon < authority.len)
	{
		long p = 80;
		if (parse_long_strict(authority[colon + 1..authority.len - 1], &p) && p > 0)
		{
			shared.port = (int)p;
		}
		else
		{
			shared.port = 80;
		}
	}
	else
	{
		shared.host = authority;
		shared.port = 80;
	}
}

fn int main(String[] args)
{
	if (args.len < 4)
	{
		io::eprintn("Usage: program <base_url> <jobs_file> <concurrency>");
		return 1;
	}

	Shared shared;
	parse_base_url(args[1], &shared);

	long conc_parsed = 4;
	(void)parse_long_strict(args[3], &conc_parsed);
	usz concurrency = conc_parsed > 1 ? (usz)conc_parsed : 1;

	char[]? content_res = read_all_bytes(args[2]);
	if (catch err = content_res)
	{
		io::eprintfn("Failed to open %s", args[2]);
		return 1;
	}
	char[] content = content_res;
	defer mem::free(content.ptr);

	Job* jobs = null;
	usz job_count = 0;
	usz job_cap = 0;
	defer if (jobs != null) mem::free(jobs);

	usz pos = 0;
	while (pos < content.len)
	{
		usz start = pos;
		while (pos < content.len && content[pos] != '\n') pos++;
		usz end = pos;
		if (pos < content.len && content[pos] == '\n') pos++;
		while (start < end && is_space(content[start])) start++;
		while (end > start && is_space(content[end - 1])) end--;
		if (start == end || content[start] == '#') continue;

		usz id_end = start;
		while (id_end < end && !is_space(content[id_end])) id_end++;
		usz t_start = id_end;
		while (t_start < end && is_space(content[t_start])) t_start++;
		if (t_start >= end) continue;
		usz t_end = t_start;
		while (t_end < end && !is_space(content[t_end])) t_end++;

		long timeout_ms = 0;
		if (!parse_long_strict(content[t_start..t_end - 1], &timeout_ms)) continue;

		if (job_count == job_cap)
		{
			usz next_cap = job_cap != 0 ? job_cap * 2 : 32;
			Job* next = mem::alloc_array(Job, next_cap).ptr;
			for (usz k = 0; k < job_count; k++) next[k] = jobs[k];
			if (jobs != null) mem::free(jobs);
			jobs = next;
			job_cap = next_cap;
		}
		jobs[job_count].id = (String)content[start..id_end - 1];
		jobs[job_count].timeout_ms = timeout_ms;
		job_count++;
	}

	JobResult* results = null;
	if (job_count > 0)
	{
		results = mem::new_array(JobResult, job_count).ptr;
	}
	defer if (results != null) mem::free(results);

	if (job_count > 0)
	{
		shared.jobs = jobs;
		shared.job_count = job_count;
		shared.results = results;
		shared.next_index = 0;
		shared.lock.init()!!;
		defer shared.lock.destroy();

		usz worker_count = concurrency < job_count ? concurrency : job_count;
		Thread[] threads = mem::alloc_array(Thread, worker_count);
		defer mem::free(threads.ptr);

		for (usz i = 0; i < worker_count; i++)
		{
			threads[i].create(&worker_main, &shared)!!;
		}
		for (usz i = 0; i < worker_count; i++)
		{
			threads[i].join()!!;
		}

		sort_results(results[:job_count], 0, (isz)job_count - 1);
	}

	usz completed = 0;
	usz failed = 0;
	long checksum = 0;

	for (usz i = 0; i < job_count; i++)
	{
		if (results[i].kind == OutcomeKind.OUTCOME_OK)
		{
			completed++;
			checksum += results[i].detail;
			io::printfn("%s ok %d", results[i].id, results[i].detail);
		}
		else if (results[i].kind == OutcomeKind.OUTCOME_HTTP_ERROR)
		{
			failed++;
			io::printfn("%s http_error %d", results[i].id, results[i].detail);
		}
		else
		{
			failed++;
			io::printfn("%s timeout", results[i].id);
		}
	}
	io::printfn("completed %d failed %d checksum %d", completed, failed, checksum);
	return 0;
}
