from std.gpu import thread_idx, block_idx, block_dim
from std.gpu.host import DeviceContext
from std.memory import UnsafePointer


fn scale_array(data: UnsafePointer[Int32], factor: Int32):
    var global_id = block_idx.x * block_dim.x + thread_idx.x
    data[global_id] *= factor


fn main() raises:
    with DeviceContext() as ctx:
        var device_buf = ctx.enqueue_create_buffer[DType.int32](8)
        with device_buf.map_to_host() as host_buf:
            for index in range(8):
                host_buf[index] = Int32(index + 1)
        ctx.enqueue_function[scale_array](
            device_buf, Int32(3), grid_dim=2, block_dim=4
        )
        ctx.synchronize()
