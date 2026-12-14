import sys


def main() -> None:
    if len(sys.argv) < 2:
        sys.stderr.write("Usage: main.py <input_file>\n")
        sys.exit(1)

    with open(sys.argv[1], "r", encoding="utf-8") as handle:
        tokens = handle.read().split()

    size = int(tokens[0])
    count = size * size
    left = [float(x) for x in tokens[1 : 1 + count]]
    right = [float(x) for x in tokens[1 + count : 1 + 2 * count]]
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

    trace = sum(product_rows[i][i] for i in range(size))
    total = sum(sum(r) for r in product_rows)
    mid = size // 2

    print(f"size {size}")
    print(f"trace {trace:.6f}")
    print(f"sum {total:.6f}")
    print(
        f"corners {product_rows[0][0]:.6f} {product_rows[mid][mid]:.6f} {product_rows[size - 1][size - 1]:.6f}"
    )


if __name__ == "__main__":
    main()
