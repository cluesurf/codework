# cython: language_level=3
# cython: infer_types=True

def sum_doubled():
    values = [1, 2, 3]
    doubled = [item * 2 for item in values]
    total = 0
    for item in doubled:
        total += item
    return total


print(sum_doubled())
