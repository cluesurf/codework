function sort_words(words, counts, low, high,    pivot_word, pivot_count, left, right, tmp) {
    if (low >= high) return
    mid = int((low + high) / 2)
    pivot_word = words[mid]
    pivot_count = counts[pivot_word]
    left = low
    right = high
    while (left <= right) {
        while (counts[words[left]] > pivot_count || (counts[words[left]] == pivot_count && words[left] < pivot_word)) {
            left++
        }
        while (counts[words[right]] < pivot_count || (counts[words[right]] == pivot_count && words[right] > pivot_word)) {
            right--
        }
        if (left <= right) {
            tmp = words[left]
            words[left] = words[right]
            words[right] = tmp
            left++
            right--
        }
    }
    if (low < right) sort_words(words, counts, low, right)
    if (left < high) sort_words(words, counts, left, high)
}

function word_frequency_file(file_path, top_count,    line, n_parts, parts, i, w, counts, total, keys, unique_count, limit, out) {
    total = 0
    while ((getline line < file_path) > 0) {
        line = tolower(line)
        gsub(/[^a-z]+/, " ", line)
        n_parts = split(line, parts, " ")
        for (i = 1; i <= n_parts; i++) {
            w = parts[i]
            if (w != "") {
                counts[w]++
                total++
            }
        }
    }
    close(file_path)

    unique_count = 0
    for (w in counts) {
        unique_count++
        keys[unique_count] = w
    }
    if (unique_count > 1) {
        sort_words(keys, counts, 1, unique_count)
    }

    limit = top_count
    if (limit > unique_count) limit = unique_count
    if (limit < 0) limit = 0

    out = ""
    for (i = 1; i <= limit; i++) {
        out = out keys[i] " " counts[keys[i]] "\n"
    }
    out = out "total " total " unique " unique_count
    return out
}
