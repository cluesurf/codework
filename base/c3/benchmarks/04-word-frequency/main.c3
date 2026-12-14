module main;

import std::io;
import std::io::file;
import std::core::mem;

struct Entry
{
	char* word;
	usz len;
	ulong hash;
	ulong count;
}

struct WordMap
{
	Entry* slots;
	usz capacity;
	usz size;
}

fn ulong fnv1a(char* data, usz len)
{
	ulong h = 14695981039346656037u64;
	for (usz i = 0; i < len; i++)
	{
		h ^= (ulong)(char)data[i];
		h *= 1099511628211u64;
	}
	return h;
}

fn bool bytes_equal(char* a, char* b, usz len)
{
	for (usz i = 0; i < len; i++)
	{
		if (a[i] != b[i]) return false;
	}
	return true;
}

fn void map_init(WordMap* map, usz initial_cap)
{
	map.capacity = initial_cap;
	map.size = 0;
	map.slots = mem::new_array(Entry, initial_cap).ptr;
}

fn void map_grow(WordMap* map)
{
	usz new_cap = map.capacity * 2;
	Entry* new_slots = mem::new_array(Entry, new_cap).ptr;
	usz mask = new_cap - 1;
	for (usz i = 0; i < map.capacity; i++)
	{
		Entry e = map.slots[i];
		if (e.word == null) continue;
		usz idx = (usz)e.hash & mask;
		while (new_slots[idx].word != null)
		{
			idx = (idx + 1) & mask;
		}
		new_slots[idx] = e;
	}
	mem::free(map.slots);
	map.slots = new_slots;
	map.capacity = new_cap;
}

fn void map_increment(WordMap* map, char* word, usz len)
{
	if ((map.size + 1) * 10 >= map.capacity * 7)
	{
		map_grow(map);
	}
	ulong hash = fnv1a(word, len);
	usz mask = map.capacity - 1;
	usz idx = (usz)hash & mask;

	while (map.slots[idx].word != null)
	{
		Entry* slot = &map.slots[idx];
		if (slot.hash == hash && slot.len == len && bytes_equal(slot.word, word, len))
		{
			slot.count++;
			return;
		}
		idx = (idx + 1) & mask;
	}

	char* copy = mem::alloc_array(char, len + 1).ptr;
	for (usz i = 0; i < len; i++)
	{
		copy[i] = word[i];
	}
	copy[len] = '\0';

	map.slots[idx].word = copy;
	map.slots[idx].len = len;
	map.slots[idx].hash = hash;
	map.slots[idx].count = 1;
	map.size++;
}

fn void map_free(WordMap* map)
{
	for (usz i = 0; i < map.capacity; i++)
	{
		if (map.slots[i].word != null)
		{
			mem::free(map.slots[i].word);
		}
	}
	mem::free(map.slots);
}

fn int compare_entries(Entry* a, Entry* b)
{
	if (b.count > a.count) return 1;
	if (b.count < a.count) return -1;
	usz min_len = a.len < b.len ? a.len : b.len;
	for (usz i = 0; i < min_len; i++)
	{
		if (a.word[i] < b.word[i]) return -1;
		if (a.word[i] > b.word[i]) return 1;
	}
	if (a.len < b.len) return -1;
	if (a.len > b.len) return 1;
	return 0;
}

fn void sort_entries(Entry[] arr, isz lo, isz hi)
{
	if (lo >= hi) return;
	Entry pivot = arr[(usz)(lo + (hi - lo) / 2)];
	isz i = lo - 1;
	isz j = hi + 1;
	while (true)
	{
		do { i++; } while (compare_entries(&arr[(usz)i], &pivot) < 0);
		do { j--; } while (compare_entries(&arr[(usz)j], &pivot) > 0);
		if (i >= j) break;
		Entry tmp = arr[(usz)i];
		arr[(usz)i] = arr[(usz)j];
		arr[(usz)j] = tmp;
	}
	sort_entries(arr, lo, j);
	sort_entries(arr, j + 1, hi);
}

fn char[]? read_all_bytes(String path)
{
	File fh = file::open(path, "rb")!;
	defer (void)fh.close();

	usz cap = 65536;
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
	map_init(&map, 1024);
	defer map_free(&map);

	usz word_cap = 128;
	usz word_len = 0;
	char* word_buf = mem::alloc_array(char, word_cap).ptr;
	defer mem::free(word_buf);

	ulong total = 0;
	for (usz i = 0; i < data.len; i++)
	{
		char b = data[i];
		bool is_upper = b >= 'A' && b <= 'Z';
		bool is_lower = b >= 'a' && b <= 'z';
		if (is_upper || is_lower)
		{
			if (word_len == word_cap)
			{
				usz next_cap = word_cap * 2;
				char* next = mem::alloc_array(char, next_cap).ptr;
				for (usz k = 0; k < word_len; k++) next[k] = word_buf[k];
				mem::free(word_buf);
				word_buf = next;
				word_cap = next_cap;
			}
			word_buf[word_len++] = is_upper ? (char)(b + 32) : b;
		}
		else if (word_len > 0)
		{
			map_increment(&map, word_buf, word_len);
			total++;
			word_len = 0;
		}
	}
	if (word_len > 0)
	{
		map_increment(&map, word_buf, word_len);
		total++;
	}

	if (map.size > 0)
	{
		Entry[] entries = mem::alloc_array(Entry, map.size);
		defer mem::free(entries.ptr);
		usz pos = 0;
		for (usz i = 0; i < map.capacity; i++)
		{
			if (map.slots[i].word != null)
			{
				entries[pos++] = map.slots[i];
			}
		}
		sort_entries(entries, 0, (isz)map.size - 1);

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
