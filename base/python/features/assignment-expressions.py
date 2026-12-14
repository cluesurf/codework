def count_long_words(words: list[str]) -> int:
    count = 0
    for word in words:
        if (length := len(word)) > 3:
            count += 1
    return count


print(count_long_words(["cat", "apple", "dog", "banana"]))
print(count_long_words(["a", "to", "be"]))
