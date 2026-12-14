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
	if (args.len < 2)
	{
		io::eprintn("Usage: program <input_file>");
		return 1;
	}

	char[]? content_res = read_all_bytes(args[1]);
	if (catch err = content_res)
	{
		io::eprintfn("Failed to open %s", args[1]);
		return 1;
	}
	char[] content = content_res;
	defer mem::free(content.ptr);

	TokenList tokens;
	Env env;
	defer if (tokens.items != null) mem::free(tokens.items);
	defer if (env.items != null) mem::free(env.items);

	usz i = 0;
	usz n = (usz)content.len;
	while (i < n)
	{
		usz line_start = i;
		while (i < n && content[i] != '\n') i++;
		usz line_end = i;
		if (i < n && content[i] == '\n') i++;

		while (line_start < line_end && code::is_space(content[line_start])) line_start++;
		while (line_end > line_start && code::is_space(content[line_end - 1])) line_end--;
		if (line_start == line_end || content[line_start] == '#') continue;

		LineOutcome res = code::eval_line(content.ptr + line_start, line_end - line_start, &tokens, &env);
		if (res.err == EvalErr.ERR_NONE)
		{
			io::printfn("ok %.6f", res.value);
		}
		else
		{
			io::printfn("error %s", code::error_tag(res.err));
		}
	}
	return 0;
}
