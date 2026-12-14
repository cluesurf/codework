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
    if len(sys.argv) < 5:
        sys.stderr.write(
            "Usage: test.py <input_ppm> <output_pgm> <out_width> <out_height> [workers]\n"
        )
        sys.exit(1)

    solution = _load_solution()
    input_path = sys.argv[1]
    output_path = sys.argv[2]
    out_w = int(sys.argv[3])
    out_h = int(sys.argv[4])

    with open(input_path, "rb") as handle:
        raw = handle.read()

    pixels, min_byte, max_byte, mean, total = solution.process_image(raw, out_w, out_h)

    header = f"P5\n{out_w} {out_h}\n255\n".encode("ascii")
    with open(output_path, "wb") as handle:
        handle.write(header)
        handle.write(pixels)

    print(f"dimensions {out_w}x{out_h} min {min_byte} max {max_byte} mean {mean:.4f} sum {total}")


if __name__ == "__main__":
    main()
