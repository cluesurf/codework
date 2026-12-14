def totalCharacters(words as (string)) as int:
    total = 0
    for word in words:
        total += word.Length
    return total

print(totalCharacters(("ant", "bear", "cat")))  # 10
print(totalCharacters(array(string, 0)))        # 0
