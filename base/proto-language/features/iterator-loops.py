def total_chars(words: list[str]) -> int:
    total = 0
    for word in words:
        total += len(word)
    return total


assert total_chars(["ant", "bear", "cat"]) == 10
assert total_chars([]) == 0
print(total_chars(["ant", "bear", "cat"]), total_chars([]))
