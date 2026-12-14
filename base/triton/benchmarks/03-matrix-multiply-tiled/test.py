import sys
import torch

from code import launch_matrix_multiply_tiled


def main() -> None:
    dimension = int(sys.argv[1]) if len(sys.argv) > 1 else 64
    if not torch.cuda.is_available():
        raise RuntimeError("CUDA GPU device is required to execute Triton kernels")

    rows = torch.arange(dimension, device="cuda", dtype=torch.float32)[:, None]
    cols = torch.arange(dimension, device="cuda", dtype=torch.float32)[None, :]
    matrix_a = (((rows * 7.0 + cols * 3.0) % 19.0) - 9.0) * 0.125
    matrix_b = (((rows * 5.0 + cols * 11.0) % 17.0) - 8.0) * 0.125

    matrix_c = launch_matrix_multiply_tiled(matrix_a, matrix_b)
    torch.cuda.synchronize()
    reference = torch.matmul(matrix_a, matrix_b)

    maximum_error = float(torch.max(torch.abs(matrix_c - reference)).item())
    if maximum_error > 1e-3:
        raise AssertionError(f"maximum_error={maximum_error:.6f}")
    print(f"PASS dimension={dimension} maximum_error={maximum_error:.6f}")


if __name__ == "__main__":
    main()
