def split(items: list[int]) -> tuple[int, list[int]]:
    head, *tail = items
    return head, tail


print(split([10, 20, 30, 40]))
print(split([7]))
