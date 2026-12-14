from array import array


def sum_view(buffer: memoryview) -> float:
    if buffer.format != "d" or buffer.ndim != 1 or not buffer.c_contiguous:
        raise ValueError("expected contiguous 1D float64 memoryview")
    total = 0.0
    for value in buffer:
        total += value
    return total


raw = array("d", [1.5, 2.5, 3.0, 4.0])
view = memoryview(raw)
print(sum_view(view))
