use bytes;
use fmt;
use io;
use os;
use sort;
use strconv;
use strings;

type entry = struct {
	word: str,
	hash: u64,
	count: u64,
	occupied: bool,
};

type word_map = struct {
	slots: []entry,
	count: size,
};

fn fnv1a(data: []u8) u64 = {
	let h: u64 = 14695981039346656037u64;
	for (let i = 0z; i < len(data); i += 1) {
		h ^= data[i]: u64;
		h *= 1099511628211u64;
	};
	return h;
};

fn map_init(cap: size) word_map = {
	let slots: []entry = alloc([entry {
		word = "",
		hash = 0,
		count = 0,
		occupied = false,
	}...], cap)!;
	return word_map {
		slots = slots,
		count = 0,
	};
};

fn map_free(m: *word_map) void = {
	for (let i = 0z; i < len(m.slots); i += 1) {
		if (m.slots[i].occupied) {
			free(m.slots[i].word);
		};
	};
	free(m.slots);
};

fn map_grow(m: *word_map) void = {
	const new_cap = len(m.slots) * 2;
	let new_slots: []entry = alloc([entry {
		word = "",
		hash = 0,
		count = 0,
		occupied = false,
	}...], new_cap)!;
	const mask = new_cap - 1;
	for (let i = 0z; i < len(m.slots); i += 1) {
		if (!m.slots[i].occupied) {
			continue;
		};
		let idx = (m.slots[i].hash: size) & mask;
		for (new_slots[idx].occupied) {
			idx = (idx + 1) & mask;
		};
		new_slots[idx] = m.slots[i];
	};
	free(m.slots);
	m.slots = new_slots;
};

fn map_increment(m: *word_map, word_bytes: []u8) void = {
	if ((m.count + 1) * 10 >= len(m.slots) * 7) {
		map_grow(m);
	};
	const h = fnv1a(word_bytes);
	const mask = len(m.slots) - 1;
	let idx = (h: size) & mask;
	for (m.slots[idx].occupied) {
		if (m.slots[idx].hash == h) {
			const existing = strings::toutf8(m.slots[idx].word);
			if (bytes::equal(existing, word_bytes)) {
				m.slots[idx].count += 1;
				return;
			};
		};
		idx = (idx + 1) & mask;
	};
	const s = strings::fromutf8(word_bytes)!;
	m.slots[idx] = entry {
		word = strings::dup(s)!,
		hash = h,
		count = 1,
		occupied = true,
	};
	m.count += 1;
};

fn cmp_entries(a: const *opaque, b: const *opaque) int = {
	const ea = a: const *entry;
	const eb = b: const *entry;
	if (eb.count > ea.count) {
		return 1;
	};
	if (eb.count < ea.count) {
		return -1;
	};
	return strings::compare(ea.word, eb.word);
};

export fn main() void = {
	if (len(os::args) < 2) {
		fmt::errorln("Usage: program <input_file> [top_n]")!;
		os::exit(1);
	};

	let top_n: size = 10;
	if (len(os::args) > 2) {
		match (strconv::stoz(os::args[2])) {
		case let v: size =>
			top_n = v;
		case =>
			top_n = 0;
		};
	};

	const fh = match (os::open(os::args[1])) {
	case let f: io::file =>
		yield f;
	case =>
		fmt::errorfln("Failed to open {}", os::args[1])!;
		os::exit(1);
	};
	const data = io::drain(fh)!;
	io::close(fh)!;
	defer free(data);

	let m = map_init(1024);
	defer map_free(&m);

	let word_buf: []u8 = alloc([0u8...], 128)!;
	defer free(word_buf);
	let word_len: size = 0;

	let total: u64 = 0;
	for (let i = 0z; i < len(data); i += 1) {
		const b = data[i];
		const is_upper = b >= 0x41u8 && b <= 0x5Au8;
		const is_lower = b >= 0x61u8 && b <= 0x7Au8;
		if (is_upper || is_lower) {
			if (word_len == len(word_buf)) {
				let grown: []u8 = alloc([0u8...], len(word_buf) * 2)!;
				grown[..word_len] = word_buf[..word_len];
				free(word_buf);
				word_buf = grown;
			};
			word_buf[word_len] = if (is_upper) b + 32u8 else b;
			word_len += 1;
		} else if (word_len > 0) {
			map_increment(&m, word_buf[..word_len]);
			total += 1;
			word_len = 0;
		};
	};
	if (word_len > 0) {
		map_increment(&m, word_buf[..word_len]);
		total += 1;
	};

	if (m.count > 0) {
		let entries: []entry = alloc([entry {
			word = "",
			hash = 0,
			count = 0,
			occupied = false,
		}...], m.count)!;
		defer free(entries);
		let pos: size = 0;
		for (let i = 0z; i < len(m.slots); i += 1) {
			if (m.slots[i].occupied) {
				entries[pos] = m.slots[i];
				pos += 1;
			};
		};
		sort::sort(entries: []opaque, size(entry), &cmp_entries);
		const print_count = if (top_n < m.count) top_n else m.count;
		for (let i = 0z; i < print_count; i += 1) {
			fmt::printfln("{} {}", entries[i].word, entries[i].count)!;
		};
	};

	fmt::printfln("total {} unique {}", total, m.count)!;
};
