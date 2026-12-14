def make_counter(start: int):
    count = start

    def increment(step: int) -> int:
        nonlocal count
        count += step
        return count

    return increment


counter = make_counter(10)
print(counter(3))
print(counter(2))
