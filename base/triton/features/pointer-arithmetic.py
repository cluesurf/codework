import triton
import triton.language as tl

@triton.jit
def pointer_step_kernel(base_ptr, val_out_ptr, diff_out_ptr):
    # Pointer addition scales automatically by element dtype byte width
    val_at_2 = tl.load(base_ptr + 2)
    elem_diff = (base_ptr + 3).to(tl.int64) - base_ptr.to(tl.int64)
    tl.store(val_out_ptr, val_at_2)
    tl.store(diff_out_ptr, elem_diff // (val_at_2.dtype.primitive_bitwidth // 8))
