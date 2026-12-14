from std.gpu import thread_idx, barrier
from std.gpu.memory import AddressSpace
from std.memory import UnsafePointer, stack_allocation


fn neighbor_sum(
    input: UnsafePointer[Int32],
    output: UnsafePointer[Int32],
):
    var shared = stack_allocation[4, Int32, address_space=AddressSpace.SHARED]()
    var tid = thread_idx.x
    shared[tid] = input[tid]
    barrier()
    output[tid] = shared[(tid + 1) % 4] + shared[tid]
