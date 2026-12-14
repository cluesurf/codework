from std.gpu import thread_idx
from std.gpu.host import DeviceContext
from std.memory import UnsafePointer


fn loss_backward(
    xs: UnsafePointer[Float32],
    ys: UnsafePointer[Float32],
    d_out: UnsafePointer[Float32],
    d_xs: UnsafePointer[Float32],
    d_ys: UnsafePointer[Float32],
):
    var tid = thread_idx.x
    # Reverse-mode adjoint of loss(x, y) = x * x + 3 * y.
    d_xs[tid] = 2.0 * xs[tid] * d_out[tid]
    d_ys[tid] = 3.0 * d_out[tid]


fn main() raises:
    with DeviceContext() as ctx:
        var xs = ctx.enqueue_create_buffer[DType.float32](2)
        var ys = ctx.enqueue_create_buffer[DType.float32](2)
        var seeds = ctx.enqueue_create_buffer[DType.float32](2)
        var d_xs = ctx.enqueue_create_buffer[DType.float32](2)
        var d_ys = ctx.enqueue_create_buffer[DType.float32](2)
        ctx.enqueue_function[loss_backward](xs, ys, seeds, d_xs, d_ys, grid_dim=1, block_dim=2)
        ctx.synchronize()
