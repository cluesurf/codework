def dynamic_sequence():
    slot = 10
    first = slot + 5
    slot = "ten"
    second = len(slot)
    return [first, second]

print(dynamic_sequence())  # [15, 3]
