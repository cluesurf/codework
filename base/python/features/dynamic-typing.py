def dynamic_sequence() -> list[int]:
    slot: object = 10
    first = slot + 5  # type: ignore[operator]
    slot = "ten"
    second = len(slot)
    return [first, second]


print(dynamic_sequence())
