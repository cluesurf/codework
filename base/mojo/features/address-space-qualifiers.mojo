from std.gpu import thread_idx, barrier
from std.gpu.memory import AddressSpace
from std.memory import UnsafePointer, stack_allocation


fn add_bias(
    bias: Float32,
    values: UnsafePointer[Float32, address_space=AddressSpace.GLOBAL],
):
    var tile = stack_allocation[4, Float32, address_space=AddressSpace.SHARED]()
    var tid = thread_idx.x
    tile[tid] = values[tid]
    barrier()
    values[tid] = tile[tid] + bias
