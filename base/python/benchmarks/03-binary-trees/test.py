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
    requested = int(sys.argv[1]) if len(sys.argv) > 1 else 14
    print("\n".join(solution.run_binary_trees(requested)))


if __name__ == "__main__":
    main()
