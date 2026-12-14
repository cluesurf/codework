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
        raw_lines = handle.read().splitlines()

    output: list[str] = []
    for raw in raw_lines:
        line = raw.strip()
        if not line or line.startswith("#"):
            continue
        output.append(solution.evaluate_line(line))

    sys.stdout.write("\n".join(output) + ("\n" if output else ""))


if __name__ == "__main__":
    main()
