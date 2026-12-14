from collections import Counter
import re

WORD_PATTERN = re.compile(rb"[a-z]+")


def count_word_frequencies(raw: bytes, top_n: int) -> tuple[list[tuple[str, int]], int, int]:
    words = WORD_PATTERN.findall(raw.lower())
    counts = Counter(words)
    total = len(words)

    entries = sorted(counts.items(), key=lambda item: (-item[1], item[0]))
    top = [(word.decode("ascii"), count) for word, count in entries[:top_n]]
    return (top, total, len(counts))
