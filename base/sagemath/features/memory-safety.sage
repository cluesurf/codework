from array import array


def sum_slice(view):
    return sum(view)


# SageMath runs on reference-counted CPython: a read-only memoryview pins the
# buffer against resizing until released, preventing dangling slices.
values = array("q", [2, 4, 6])
with memoryview(values).toreadonly() as view:
    total = sum_slice(view)

values.append(8)
assert total == 12 and len(values) == 4
print(total, len(values))
