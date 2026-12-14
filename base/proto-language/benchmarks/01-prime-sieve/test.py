# CLI harness for 01-prime-sieve in Proto Language.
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

    small = solution.prime_sieve_summary(10)
    if small != (4, 7, 17):
        sys.stderr.write(f"FAIL N=10 got {small}\n")
        sys.exit(1)

    limit = int(sys.argv[1]) if len(sys.argv) > 1 else 10000
    result = solution.prime_sieve_summary(limit)
    if limit == 10000 and result != (1229, 9973, 5736396):
        sys.stderr.write(f"FAIL N=10000 got {result}\n")
        sys.exit(1)

    construct, _ = solution.build_prime_length_construct(min(limit, 100))
    if len(construct.segments) != 1:
        sys.stderr.write("FAIL construct segment mismatch\n")
        sys.exit(1)

    print(f"{result[0]} {result[1]} {result[2]}")


if __name__ == "__main__":
    main()
