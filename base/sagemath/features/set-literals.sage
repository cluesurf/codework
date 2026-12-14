def unique_tag_count():
    tags = {"red", "blue", "red", "green"}
    return len(tags)


count = unique_tag_count()
assert count == 3
print(count)
