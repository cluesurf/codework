def multiply_matrices(
    size: int, left: list[float], right: list[float]
) -> list[list[float]]:
    right_rows = [right[k * size : (k + 1) * size] for k in range(size)]
    product_rows: list[list[float]] = []
    for row in range(size):
        left_row = left[row * size : (row + 1) * size]
        product_row = [0.0] * size
        for inner in range(size):
            scale = left_row[inner]
            if scale == 0.0:
                continue
            b_row = right_rows[inner]
            for col in range(size):
                product_row[col] += scale * b_row[col]
        product_rows.append(product_row)
    return product_rows


def summarize_matrix(
    size: int, product_rows: list[list[float]]
) -> tuple[float, float, tuple[float, float, float]]:
    trace = sum(product_rows[i][i] for i in range(size))
    total = sum(sum(r) for r in product_rows)
    mid = size // 2
    corners = (
        product_rows[0][0],
        product_rows[mid][mid],
        product_rows[size - 1][size - 1],
    )
    return (trace, total, corners)
