# 04-word-frequency in QuantoScript (1-based string and list indexing)

func ascii_lower_letter(character) {
    code = ord(character)
    if code >= 65 && code <= 90 {
        return chr(code + 32)
    } maybe code >= 97 && code <= 122 {
        return character
    }
    return ""
}

func entry_precedes(left, right) {
    if left["count"] > right["count"] {
        return true
    } maybe left["count"] < right["count"] {
        return false
    }
    return left["word"] < right["word"]
}

func sort_entries(entries) {
    size = len(entries)
    if size <= 1 {
        return entries
    }
    middle = floor(size / 2)
    left_part = []
    right_part = []
    index = 1
    while index <= middle {
        left_part.append(entries[index])
        index = index + 1
    }
    while index <= size {
        right_part.append(entries[index])
        index = index + 1
    }

    left_sorted = sort_entries(left_part)
    right_sorted = sort_entries(right_part)
    merged = []
    left_index = 1
    right_index = 1
    while left_index <= len(left_sorted) && right_index <= len(right_sorted) {
        if entry_precedes(left_sorted[left_index], right_sorted[right_index]) {
            merged.append(left_sorted[left_index])
            left_index = left_index + 1
        } else {
            merged.append(right_sorted[right_index])
            right_index = right_index + 1
        }
    }
    while left_index <= len(left_sorted) {
        merged.append(left_sorted[left_index])
        left_index = left_index + 1
    }
    while right_index <= len(right_sorted) {
        merged.append(right_sorted[right_index])
        right_index = right_index + 1
    }
    return merged
}

func count_word_frequencies(text, top_count) {
    counts = {}
    total_words = 0
    current = ""
    length = len(text)
    index = 1

    while index <= length {
        lowered = ascii_lower_letter(text[index])
        if len(lowered) > 0 {
            current = current + lowered
        } maybe len(current) > 0 {
            if counts.contains(current) {
                counts[current] = counts[current] + 1
            } else {
                counts[current] = 1
            }
            total_words = total_words + 1
            current = ""
        }
        index = index + 1
    }

    if len(current) > 0 {
        if counts.contains(current) {
            counts[current] = counts[current] + 1
        } else {
            counts[current] = 1
        }
        total_words = total_words + 1
    }

    keys = counts.keys()
    entries = []
    key_index = 1
    while key_index <= len(keys) {
        word = keys[key_index]
        entries.append({"word": word, "count": counts[word]})
        key_index = key_index + 1
    }

    sorted = sort_entries(entries)
    limit = top_count
    if limit > len(sorted) {
        limit = len(sorted)
    }
    if limit < 0 {
        limit = 0
    }

    selected = []
    pos = 1
    while pos <= limit {
        selected.append(sorted[pos])
        pos = pos + 1
    }

    return {
        "entries": selected,
        "total": total_words,
        "unique": len(sorted)
    }
}
