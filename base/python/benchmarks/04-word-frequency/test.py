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
        sys.stderr.write("Usage: test.py <input_file> [top_n]\n")
        sys.exit(1)

    solution = _load_solution()
    file_path = sys.argv[1]
    top_n = max(0, int(sys.argv[2])) if len(sys.argv) > 2 else 10

    with open(file_path, "rb") as handle:
        raw = handle.read()

    top, total, unique = solution.count_word_frequencies(raw, top_n)
    lines = [f"{word} {count}" for word, count in top]
    lines.append(f"total {total} unique {unique}")
    sys.stdout.write("\n".join(lines) + "\n")


if __name__ == "__main__":
    main()
