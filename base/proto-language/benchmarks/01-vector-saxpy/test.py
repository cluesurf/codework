# CLI harness for 01-vector-saxpy in Proto Language.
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
    count = int(sys.argv[1]) if len(sys.argv) > 1 else 65536
    alpha = 2.5

    input_x = [((i % 97) - 48.0) * 0.25 for i in range(count)]
    output_y = [((i % 53) - 26.0) * 0.5 for i in range(count)]
    expected = [alpha * input_x[i] + output_y[i] for i in range(count)]

    solution.vector_saxpy(alpha, input_x, output_y)

    maximum_error = 0.0
    for i in range(count):
        delta = abs(output_y[i] - expected[i])
        if delta > maximum_error:
            maximum_error = delta

    construct = solution.build_score_segment(min(count, 100))
    if len(construct.segments) != 1:
        sys.stderr.write("FAIL construct segment mismatch\n")
        sys.exit(1)

    if maximum_error > 1e-4:
        sys.stderr.write(f"FAIL maximum_error={maximum_error:.6f}\n")
        sys.exit(1)

    print(f"PASS count={count} maximum_error={maximum_error:.6f}")


if __name__ == "__main__":
    main()
