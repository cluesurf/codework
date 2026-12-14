from collections import defaultdict


def count_words(words: list[str]) -> defaultdict[str, int]:
    counts: defaultdict[str, int] = defaultdict(int)
    for word in words:
        counts[word] += 1
    return counts


counts = count_words(["apple", "pear", "apple"])
print(dict(counts))
print(counts["banana"])
