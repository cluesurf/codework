# cython: language_level=3

def make_counter(int start):
    count = start

    def increment(int step):
        nonlocal count
        count += step
        return count

    return increment


counter = make_counter(10)
print(counter(3))
print(counter(2))
