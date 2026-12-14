# 04. Word frequency

Count ASCII word occurrences in a supplied UTF-8 document and output deterministically sorted top results.

## Command-line interface

```text
<program> <input_file> [top_n]
```

- `input_file`: path to a UTF-8 text file.
- `top_n`: non-negative integer count of top words to print (default `10`).

## Standard algorithm

1. Read `<input_file>` as UTF-8 text or raw bytes.
2. Extract every maximal contiguous sequence of ASCII letters (`A-Z`, `a-z`), converting `A-Z` to lowercase `a-z`. All other bytes (digits, punctuation, whitespace, non-ASCII UTF-8 bytes) terminate the current word.
3. Count occurrences of each word in a hash map. Track `total_words` and `unique_words`.
4. Sort `(word, count)` entries by `count` descending, breaking ties by `word` ascending in standard ASCII lexicographical order.
5. Print the first `min(top_n, unique_words)` entries followed by the summary line.

## Required output

```text
<word_1> <count_1>
<word_2> <count_2>
...
total <total_words> unique <unique_words>
```

Empty inputs print only `total 0 unique 0`.
