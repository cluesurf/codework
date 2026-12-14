import sys
import torch

from code import launch_vector_saxpy


def main() -> None:
    count = int(sys.argv[1]) if len(sys.argv) > 1 else 65536
    alpha = 2.5
    if not torch.cuda.is_available():
        raise RuntimeError("CUDA GPU device is required to execute Triton kernels")

    indices = torch.arange(count, device="cuda", dtype=torch.float32)
    x_tensor = ((indices % 97) - 48.0) * 0.25
    y_tensor = ((indices % 53) - 26.0) * 0.5
    expected = alpha * x_tensor + y_tensor

    launch_vector_saxpy(alpha, x_tensor, y_tensor)
    torch.cuda.synchronize()

    maximum_error = float(torch.max(torch.abs(y_tensor - expected)).item())
    if maximum_error > 1e-4:
        raise AssertionError(f"maximum_error={maximum_error:.6f}")
    print(f"PASS count={count} maximum_error={maximum_error:.6f}")


if __name__ == "__main__":
    main()
