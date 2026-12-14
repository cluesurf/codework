def total_chars(words: list[str]) -> int:
    total = 0
    for word in words:
        total += len(word)
    return total


print(total_chars(["ant", "bear", "cat"]))
print(total_chars([]))
