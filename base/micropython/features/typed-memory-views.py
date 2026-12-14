from array import array


def sum_view(buf):
    if not isinstance(buf, memoryview):
        raise TypeError("expected a contiguous 1D memoryview")
    total = 0.0
    for value in buf:
        total += value
    return total


raw = array("d", [1.5, 2.5, 3.0, 4.0])
view = memoryview(raw)
print(sum_view(view))
