def tail_pair(items: list[int]) -> tuple[int, int]:
    return (items[-1], items[-2])


print(tail_pair([10, 20, 30, 40, 50]))
