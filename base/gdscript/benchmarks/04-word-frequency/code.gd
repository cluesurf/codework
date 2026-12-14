extends RefCounted

static func count_words(raw: PackedByteArray, top_n: int) -> PackedStringArray:
	var counts: Dictionary = {}
	var total_words: int = 0
	var current := PackedByteArray()

	for byte_val in raw:
		if byte_val >= 65 and byte_val <= 90:
			current.append(byte_val + 32)
		elif byte_val >= 97 and byte_val <= 122:
			current.append(byte_val)
		elif current.size() > 0:
			var word: String = current.get_string_from_ascii()
			counts[word] = int(counts.get(word, 0)) + 1
			total_words += 1
			current.clear()

	if current.size() > 0:
		var word: String = current.get_string_from_ascii()
		counts[word] = int(counts.get(word, 0)) + 1
		total_words += 1

	var entries: Array = []
	for key in counts.keys():
		entries.append([key, int(counts[key])])

	entries.sort_custom(func(a: Array, b: Array) -> bool:
		if a[1] != b[1]:
			return a[1] > b[1]
		return a[0] < b[0]
	)

	var lines := PackedStringArray()
	var limit: int = mini(maxi(0, top_n), entries.size())
	for index in range(limit):
		lines.append("%s %d" % [entries[index][0], entries[index][1]])
	lines.append("total %d unique %d" % [total_words, entries.size()])
	return lines
