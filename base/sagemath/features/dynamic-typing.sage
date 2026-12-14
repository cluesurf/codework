def dynamic_sequence():
    slot = 10
    summed = slot + 5
    slot = "ten"
    length = len(slot)
    return [summed, length]


result = dynamic_sequence()
assert result == [15, 3]
print(result)
