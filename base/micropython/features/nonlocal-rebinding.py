def make_counter(start):
    count = start

    def increment(step):
        nonlocal count
        count += step
        return count

    return increment


counter = make_counter(10)
print(counter(3))
print(counter(2))
