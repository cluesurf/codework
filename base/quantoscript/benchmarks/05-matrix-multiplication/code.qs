# 05-matrix-multiplication in QuantoScript (1-based indexing)

func format_fixed6(value) {
    clean = value
    if clean == 0.0 {
        clean = 0.0
    }
    negative = clean < 0.0
    if negative {
        clean = -clean
    }
    scaled = floor(clean * 1000000.0 + 0.5)
    whole = floor(scaled / 1000000)
    fraction = scaled - whole * 1000000
    fraction_text = str(int(fraction))
    while len(fraction_text) < 6 {
        fraction_text = "0" + fraction_text
    }
    prefix = ""
    if negative && scaled > 0 {
        prefix = "-"
    }
    return prefix + str(int(whole)) + "." + fraction_text
}

func multiply_matrices(size, matrix_a, matrix_b) {
    cell_count = size * size
    product = []
    repeat cell_count {
        product.append(0.0)
    }

    row = 0
    while row < size {
        row_offset = row * size
        pivot = 0
        while pivot < size {
            factor = matrix_a[row_offset + pivot + 1]
            b_offset = pivot * size
            column = 0
            while column < size {
                target = row_offset + column + 1
                product[target] = product[target] + factor * matrix_b[b_offset + column + 1]
                column = column + 1
            }
            pivot = pivot + 1
        }
        row = row + 1
    }

    trace = 0.0
    index = 0
    while index < size {
        trace = trace + product[index * size + index + 1]
        index = index + 1
    }

    total_sum = 0.0
    cell = 1
    while cell <= cell_count {
        total_sum = total_sum + product[cell]
        cell = cell + 1
    }

    middle = floor(size / 2)
    return {
        "size": size,
        "trace": trace,
        "sum": total_sum,
        "first": product[1],
        "middle": product[middle * size + middle + 1],
        "last": product[cell_count]
    }
}
