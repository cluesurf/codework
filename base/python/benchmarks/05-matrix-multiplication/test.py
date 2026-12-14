import importlib.util
import os
import sys


def _load_solution():
    path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "code.py")
    spec = importlib.util.spec_from_file_location("benchmark_code", path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def main() -> None:
    if len(sys.argv) < 2:
        sys.stderr.write("Usage: test.py <input_file>\n")
        sys.exit(1)

    solution = _load_solution()
    with open(sys.argv[1], "r", encoding="utf-8") as handle:
        tokens = handle.read().split()

    size = int(tokens[0])
    count = size * size
    left = [float(x) for x in tokens[1 : 1 + count]]
    right = [float(x) for x in tokens[1 + count : 1 + 2 * count]]

    product_rows = solution.multiply_matrices(size, left, right)
    trace, total, corners = solution.summarize_matrix(size, product_rows)

    print(f"size {size}")
    print(f"trace {trace:.6f}")
    print(f"sum {total:.6f}")
    print(f"corners {corners[0]:.6f} {corners[1]:.6f} {corners[2]:.6f}")


if __name__ == "__main__":
    main()
