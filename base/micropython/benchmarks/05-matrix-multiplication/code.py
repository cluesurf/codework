import array


def parse_matrices(content):
    tokens = content.split()
    size = int(tokens[0])
    count = size * size
    left = array.array("d", [float(tokens[1 + i]) for i in range(count)])
    right = array.array("d", [float(tokens[1 + count + i]) for i in range(count)])
    return (size, left, right)


def multiply_matrices(size, left, right):
    count = size * size
    product = array.array("d", [0.0] * count)

    for row in range(size):
        row_offset = row * size
        for pivot in range(size):
            factor = left[row_offset + pivot]
            pivot_offset = pivot * size
            for col in range(size):
                product[row_offset + col] += factor * right[pivot_offset + col]

    trace = 0.0
    for i in range(size):
        trace += product[i * size + i]

    total_sum = 0.0
    for i in range(count):
        total_sum += product[i]

    mid = size // 2
    c00 = product[0]
    cmid = product[mid * size + mid]
    clast = product[count - 1]

    return [
        "size %d" % size,
        "trace %.6f" % trace,
        "sum %.6f" % total_sum,
        "corners %.6f %.6f %.6f" % (c00, cmid, clast),
    ]
