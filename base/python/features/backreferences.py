import re

DUPLICATE_WORD = re.compile(r"\b([a-z]+)\s+\1\b")


def find_duplicate(text: str) -> str | None:
    match = DUPLICATE_WORD.search(text)
    return match.group(1) if match is not None else None


print(find_duplicate("the the cat"))
print(find_duplicate("the cat sat"))
