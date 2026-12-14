module code;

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
	ulong h = 14695981039346656037UL;
	for (usz i = 0; i < len; i++)
	{
		h ^= (ulong)(char)data[i];
		h *= 1099511628211UL;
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
	map.slots = mem::new_array(Entry, (sz)initial_cap).ptr;
}

fn void map_grow(WordMap* map)
{
	usz new_cap = map.capacity * 2;
	Entry* new_slots = mem::new_array(Entry, (sz)new_cap).ptr;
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

	char* copy = mem::alloc_array(char, (sz)(len + 1)).ptr;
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

fn void sort_entries(Entry[] arr, sz lo, sz hi)
{
	if (lo >= hi) return;
	Entry pivot = arr[(usz)(lo + (hi - lo) / 2)];
	sz i = lo - 1;
	sz j = hi + 1;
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

fn ulong count_words(char[] data, WordMap* map)
{
	usz word_cap = 128;
	usz word_len = 0;
	char* word_buf = mem::alloc_array(char, (sz)word_cap).ptr;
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
				char* next = mem::alloc_array(char, (sz)next_cap).ptr;
				for (usz k = 0; k < word_len; k++) next[k] = word_buf[k];
				mem::free(word_buf);
				word_buf = next;
				word_cap = next_cap;
			}
			word_buf[word_len++] = is_upper ? (char)(b + 32) : b;
		}
		else if (word_len > 0)
		{
			map_increment(map, word_buf, word_len);
			total++;
			word_len = 0;
		}
	}
	if (word_len > 0)
	{
		map_increment(map, word_buf, word_len);
		total++;
	}
	return total;
}
