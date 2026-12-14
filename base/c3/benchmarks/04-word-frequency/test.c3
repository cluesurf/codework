module main;

import std::io;
import std::io::file;
import std::core::mem;
import code;

fn char[]? read_all_bytes(String path)
{
	File fh = file::open(path, "rb")!;
	defer (void)fh.close();

	usz cap = 65536;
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

fn usz parse_usz_or(String s, usz fallback)
{
	if (s.len == 0) return fallback;
	if (s[0] == '-') return 0;
	usz val = 0;
	for (usz i = 0; i < s.len; i++)
	{
		if (s[i] < '0' || s[i] > '9') break;
		val = val * 10 + (usz)(s[i] - '0');
	}
	return val;
}

fn int main(String[] args)
{
	if (args.len < 2)
	{
		io::eprintn("Usage: program <input_file> [top_n]");
		return 1;
	}

	usz top_n = 10;
	if (args.len > 2)
	{
		top_n = parse_usz_or(args[2], 10);
	}

	char[]? data_res = read_all_bytes(args[1]);
	if (catch err = data_res)
	{
		io::eprintfn("Failed to open %s", args[1]);
		return 1;
	}
	char[] data = data_res;
	defer mem::free(data.ptr);

	WordMap map;
	code::map_init(&map, 1024);
	defer code::map_free(&map);

	ulong total = code::count_words(data, &map);

	if (map.size > 0)
	{
		Entry[] entries = mem::alloc_array(Entry, (sz)map.size);
		defer mem::free(entries.ptr);
		usz pos = 0;
		for (usz i = 0; i < map.capacity; i++)
		{
			if (map.slots[i].word != null)
			{
				entries[pos++] = map.slots[i];
			}
		}
		code::sort_entries(entries, 0, (sz)map.size - 1);

		usz print_count = top_n < map.size ? top_n : map.size;
		for (usz i = 0; i < print_count; i++)
		{
			String w = (String)entries[i].word[:entries[i].len];
			io::printfn("%s %d", w, entries[i].count);
		}
	}

	io::printfn("total %d unique %d", total, map.size);
	return 0;
}
