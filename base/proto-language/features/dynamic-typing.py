def dynamic_sequence() -> list[int]:
    slot = 10
    first = slot + 5
    slot = "ten"
    second = len(slot)
    return [first, second]


result = dynamic_sequence()
assert result == [15, 3]
print(result)
