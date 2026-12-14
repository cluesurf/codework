import sys
import torch
import torch.nn.functional as F

from code import launch_sobel_2d_stencil


def main() -> None:
    width = int(sys.argv[1]) if len(sys.argv) > 1 else 128
    height = int(sys.argv[2]) if len(sys.argv) > 2 else 128
    if not torch.cuda.is_available():
        raise RuntimeError("CUDA GPU device is required to execute Triton kernels")

    ys = torch.arange(height, device="cuda", dtype=torch.float32)[:, None]
    xs = torch.arange(width, device="cuda", dtype=torch.float32)[None, :]
    image = (xs * 3.0 + ys * 5.0) % 256.0

    actual = launch_sobel_2d_stencil(image)
    torch.cuda.synchronize()

    padded = F.pad(image[None, None, :, :], (1, 1, 1, 1), mode="replicate")
    kx = torch.tensor([[-1.0, 0.0, 1.0], [-2.0, 0.0, 2.0], [-1.0, 0.0, 1.0]], device="cuda")[None, None]
    ky = torch.tensor([[-1.0, -2.0, -1.0], [0.0, 0.0, 0.0], [1.0, 2.0, 1.0]], device="cuda")[None, None]
    gx = F.conv2d(padded, kx)[0, 0]
    gy = F.conv2d(padded, ky)[0, 0]
    expected = torch.sqrt(gx * gx + gy * gy)

    maximum_error = float(torch.max(torch.abs(actual - expected)).item())
    if maximum_error > 1e-4:
        raise AssertionError(f"maximum_error={maximum_error:.6f}")
    print(f"PASS width={width} height={height} maximum_error={maximum_error:.6f}")


if __name__ == "__main__":
    main()
