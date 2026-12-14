def count_words(raw, top_n):
    counts = {}
    total_words = 0
    current = bytearray()

    for byte_val in raw:
        if 65 <= byte_val <= 90:
            current.append(byte_val + 32)
        elif 97 <= byte_val <= 122:
            current.append(byte_val)
        elif len(current) > 0:
            word = current.decode("ascii")
            counts[word] = counts.get(word, 0) + 1
            total_words += 1
            current = bytearray()

    if len(current) > 0:
        word = current.decode("ascii")
        counts[word] = counts.get(word, 0) + 1
        total_words += 1

    entries = list(counts.items())
    entries.sort(key=lambda pair: (-pair[1], pair[0]))

    limit = top_n if top_n < len(entries) else len(entries)
    if limit < 0:
        limit = 0
    lines = ["%s %d" % (entries[i][0], entries[i][1]) for i in range(limit)]
    lines.append("total %d unique %d" % (total_words, len(entries)))
    return lines
