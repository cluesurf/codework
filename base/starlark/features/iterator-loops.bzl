def total_chars(words):
    total = 0
    for word in words:
        total += len(word)
    return total

print(total_chars(["ant", "bear", "cat"]))  # 10
print(total_chars([]))                      # 0
