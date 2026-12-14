# CLI harness for 03-group-summary in Proto Language.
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

    observations = [
        ("alpha", 10.0),
        ("alpha", 12.0),
        ("alpha", 14.0),
        ("alpha", 16.0),
        ("alpha", 18.0),
        ("beta", 2.0),
        ("beta", 4.0),
        ("beta", 6.0),
        ("beta", 8.0),
        ("gamma", 100.0),
        ("gamma", 100.0),
        ("gamma", 106.0),
    ]

    rows = solution.group_summary(observations)
    if (
        len(rows) != 3
        or rows[0]["count"] != 5
        or abs(rows[0]["mean"] - 14.0) > 1e-6
        or rows[1]["count"] != 4
        or abs(rows[1]["median"] - 5.0) > 1e-6
        or rows[2]["count"] != 3
        or abs(rows[2]["median"] - 100.0) > 1e-6
    ):
        sys.stderr.write("FAIL group summary mismatch\n")
        sys.exit(1)

    construct = solution.build_cohort_construct(len(rows))
    if len(construct.segments) != len(rows):
        sys.stderr.write("FAIL cohort construct mismatch\n")
        sys.exit(1)

    for row in rows:
        print(
            f"{row['category']} {row['count']} "
            f"{row['mean']:.6f} {row['median']:.6f} {row['stddev']:.6f}"
        )


if __name__ == "__main__":
    main()
