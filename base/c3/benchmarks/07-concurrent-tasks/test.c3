module main;

import std::io;
import std::io::file;
import std::core::mem;
import code;

fn char[]? read_all_bytes(String path)
{
	File fh = file::open(path, "rb")!;
	defer (void)fh.close();

	usz cap = 4096;
	usz len = 0;
	char* buf = mem::alloc_array(char, (sz)cap).ptr;
	while (true)
	{
		if (len == cap)
		{
			usz next_cap = cap * 2;
			char* next = mem::alloc_array(char, (sz)next_cap).ptr;
			for (usz i = 0; i < len; i++) next[i] = buf[i];
			mem::free(buf);
			buf = next;
			cap = next_cap;
		}
		sz? n_res = fh.read(buf[len..cap - 1]);
		if (catch err = n_res)
		{
			if (err == io::EOF) break;
			mem::free(buf);
			return err~;
		}
		if (n_res <= 0) break;
		len += (usz)n_res;
	}
	return buf[:len];
}

fn int main(String[] args)
{
	if (args.len < 4)
	{
		io::eprintn("Usage: program <base_url> <jobs_file> <concurrency>");
		return 1;
	}

	Shared shared;
	code::parse_base_url(args[1], &shared);

	long conc_parsed = 4;
	(void)code::parse_long_strict(args[3], &conc_parsed);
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
		while (start < end && code::is_space(content[start])) start++;
		while (end > start && code::is_space(content[end - 1])) end--;
		if (start == end || content[start] == '#') continue;

		usz id_end = start;
		while (id_end < end && !code::is_space(content[id_end])) id_end++;
		usz t_start = id_end;
		while (t_start < end && code::is_space(content[t_start])) t_start++;
		if (t_start >= end) continue;
		usz t_end = t_start;
		while (t_end < end && !code::is_space(content[t_end])) t_end++;

		long timeout_ms = 0;
		if (!code::parse_long_strict(content[t_start..t_end - 1], &timeout_ms)) continue;

		if (job_count == job_cap)
		{
			usz next_cap = job_cap != 0 ? job_cap * 2 : 32;
			Job* next = mem::alloc_array(Job, (sz)next_cap).ptr;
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
		results = mem::new_array(JobResult, (sz)job_count).ptr;
	}
	defer if (results != null) mem::free(results);

	code::run_jobs(&shared, jobs, job_count, results, concurrency);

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
