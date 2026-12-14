import triton
import triton.language as tl


@triton.jit
def matrix_multiply_tiled_kernel(
    a_pointer,
    b_pointer,
    c_pointer,
    dimension,
    stride_am,
    stride_ak,
    stride_bk,
    stride_bn,
    stride_cm,
    stride_cn,
    BLOCK_M: tl.constexpr,
    BLOCK_N: tl.constexpr,
    BLOCK_K: tl.constexpr,
):
    pid_m = tl.program_id(axis=0)
    pid_n = tl.program_id(axis=1)

    offsets_m = pid_m * BLOCK_M + tl.arange(0, BLOCK_M)
    offsets_n = pid_n * BLOCK_N + tl.arange(0, BLOCK_N)
    offsets_k = tl.arange(0, BLOCK_K)

    accumulator = tl.zeros((BLOCK_M, BLOCK_N), dtype=tl.float32)
    for k_start in range(0, dimension, BLOCK_K):
        k_indices = k_start + offsets_k
        a_ptrs = a_pointer + (offsets_m[:, None] * stride_am + k_indices[None, :] * stride_ak)
        b_ptrs = b_pointer + (k_indices[:, None] * stride_bk + offsets_n[None, :] * stride_bn)
        a_mask = (offsets_m[:, None] < dimension) & (k_indices[None, :] < dimension)
        b_mask = (k_indices[:, None] < dimension) & (offsets_n[None, :] < dimension)
        tile_a = tl.load(a_ptrs, mask=a_mask, other=0.0)
        tile_b = tl.load(b_ptrs, mask=b_mask, other=0.0)
        accumulator += tl.dot(tile_a, tile_b, allow_tf32=False)

    c_ptrs = c_pointer + (offsets_m[:, None] * stride_cm + offsets_n[None, :] * stride_cn)
    c_mask = (offsets_m[:, None] < dimension) & (offsets_n[None, :] < dimension)
    tl.store(c_ptrs, accumulator, mask=c_mask)


def launch_matrix_multiply_tiled(matrix_a, matrix_b, block_size: int = 16):
    import torch

    dimension = matrix_a.shape[0]
    matrix_c = torch.empty((dimension, dimension), device=matrix_a.device, dtype=torch.float32)
    grid = (triton.cdiv(dimension, block_size), triton.cdiv(dimension, block_size))
    matrix_multiply_tiled_kernel[grid](
        matrix_a,
        matrix_b,
        matrix_c,
        dimension,
        matrix_a.stride(0),
        matrix_a.stride(1),
        matrix_b.stride(0),
        matrix_b.stride(1),
        matrix_c.stride(0),
        matrix_c.stride(1),
        BLOCK_M=block_size,
        BLOCK_N=block_size,
        BLOCK_K=block_size,
    )
    return matrix_c
