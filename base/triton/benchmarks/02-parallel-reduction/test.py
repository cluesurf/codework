import sys
import torch

from code import launch_parallel_reduction


def main() -> None:
    count = int(sys.argv[1]) if len(sys.argv) > 1 else 65536
    if not torch.cuda.is_available():
        raise RuntimeError("CUDA GPU device is required to execute Triton kernels")

    indices = torch.arange(count, device="cuda", dtype=torch.float32)
    values = ((indices % 31) + 1.0) * 0.125
    expected_total = float(values.double().sum().item())

    partials = launch_parallel_reduction(values)
    torch.cuda.synchronize()
    actual_total = float(partials.double().sum().item())

    error = abs(actual_total - expected_total)
    if error > 1e-2:
        raise AssertionError(f"expected={expected_total:.6f} actual={actual_total:.6f}")
    print(f"PASS count={count} sum={actual_total:.6f}")


if __name__ == "__main__":
    main()
