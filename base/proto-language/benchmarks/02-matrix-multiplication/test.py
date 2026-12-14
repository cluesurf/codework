# CLI harness for 02-matrix-multiplication in Proto Language.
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
    solution = _load_solution()

    if len(sys.argv) > 1:
        with open(sys.argv[1], "r", encoding="utf-8") as handle:
            tokens = handle.read().split()
        dimension = int(tokens[0])
        count = dimension * dimension
        flat_a = [float(tokens[1 + i]) for i in range(count)]
        flat_b = [float(tokens[1 + count + i]) for i in range(count)]
        matrix_a = [flat_a[i * dimension : (i + 1) * dimension] for i in range(dimension)]
        matrix_b = [flat_b[i * dimension : (i + 1) * dimension] for i in range(dimension)]
    else:
        matrix_a = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 9.0]]
        matrix_b = [[9.0, 8.0, 7.0], [6.0, 5.0, 4.0], [3.0, 2.0, 1.0]]

    summary = solution.multiply_matrices_summary(matrix_a, matrix_b)
    corners = summary["corners"]
    if len(sys.argv) <= 1:
        if (
            abs(summary["trace"] - 189.0) > 1e-4
            or abs(summary["sum"] - 621.0) > 1e-4
            or abs(corners[0] - 30.0) > 1e-4
            or abs(corners[1] - 69.0) > 1e-4
            or abs(corners[2] - 90.0) > 1e-4
        ):
            sys.stderr.write("FAIL matrix summary mismatch\n")
            sys.exit(1)

    construct = solution.build_scoring_construct(summary["size"])
    if len(construct.segments) != 1:
        sys.stderr.write("FAIL construct segment mismatch\n")
        sys.exit(1)

    print(f"size {summary['size']}")
    print(f"trace {summary['trace']:.6f}")
    print(f"sum {summary['sum']:.6f}")
    print(f"corners {corners[0]:.6f} {corners[1]:.6f} {corners[2]:.6f}")


if __name__ == "__main__":
    main()
