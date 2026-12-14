// 04-word-frequency in ManiT (using balanced ternary trit comparator with tif)

use std::collections;

struct WordCount {
    word: str,
    count: int,
}

struct FrequencySummary {
    entries: [WordCount],
    total_words: int,
    unique_words: int,
}

fn is_ascii_letter(code: int) -> bool3 {
    if (code >= 65 && code <= 90) || (code >= 97 && code <= 122) {
        return True;
    }
    return False;
}

fn to_ascii_lower(code: int) -> int {
    if code >= 65 && code <= 90 {
        return code + 32;
    }
    return code;
}

fn compare_entries(left: &WordCount, right: &WordCount) -> trit {
    if left.count > right.count {
        return -;
    }
    if left.count < right.count {
        return +;
    }
    if left.word < right.word {
        return -;
    }
    if left.word > right.word {
        return +;
    }
    return 0;
}

fn sort_entries(entries: [WordCount]) -> [WordCount] {
    let size = entries.len();
    if size <= 1 {
        return entries;
    }
    let middle = size / 2;
    let left = sort_entries(entries.slice(0, middle));
    let right = sort_entries(entries.slice(middle, size));
    let mut merged: [WordCount] = [];
    let mut left_index = 0;
    let mut right_index = 0;

    while left_index < left.len() && right_index < right.len() {
        let order: trit = compare_entries(&left[left_index], &right[right_index]);
        tif order {
            - => {
                merged.push(left[left_index]);
                left_index = left_index + 1;
            }
            0 => {
                merged.push(left[left_index]);
                left_index = left_index + 1;
            }
            + => {
                merged.push(right[right_index]);
                right_index = right_index + 1;
            }
        }
    }
    while left_index < left.len() {
        merged.push(left[left_index]);
        left_index = left_index + 1;
    }
    while right_index < right.len() {
        merged.push(right[right_index]);
        right_index = right_index + 1;
    }
    return merged;
}

fn count_word_frequencies(raw: [int], top_count: int) -> FrequencySummary {
    let mut counts = collections::Map::new();
    let mut buffer: [int] = [];
    let mut total_words: int = 0;

    for byte_code in raw {
        if is_ascii_letter(byte_code) == True {
            buffer.push(to_ascii_lower(byte_code));
        } else if buffer.len() > 0 {
            let word = str::from_bytes(buffer);
            let previous = counts.get_or(word, 0);
            counts.insert(word, previous + 1);
            total_words = total_words + 1;
            buffer = [];
        }
    }

    if buffer.len() > 0 {
        let word = str::from_bytes(buffer);
        let previous = counts.get_or(word, 0);
        counts.insert(word, previous + 1);
        total_words = total_words + 1;
    }

    let mut entries: [WordCount] = [];
    for key in counts.keys() {
        entries.push(WordCount { word: key, count: counts.get_or(key, 0) });
    }

    let sorted = sort_entries(entries);
    let mut limit = top_count;
    if limit > sorted.len() {
        limit = sorted.len();
    }
    if limit < 0 {
        limit = 0;
    }

    return FrequencySummary {
        entries: sorted.slice(0, limit),
        total_words: total_words,
        unique_words: sorted.len(),
    };
}
