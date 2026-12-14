def sum_even_range(start: int, stop: int, step: int) -> int:
    progression = range(start, stop + 1, step)
    return sum(progression)


print(sum_even_range(2, 10, 2))
