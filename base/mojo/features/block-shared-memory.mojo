from std.gpu import thread_idx, barrier
from std.gpu.memory import AddressSpace
from std.memory import UnsafePointer, stack_allocation


fn reverse_block(
    input: UnsafePointer[Int32],
    output: UnsafePointer[Int32],
):
    var scratch = stack_allocation[4, Int32, address_space=AddressSpace.SHARED]()
    var tid = thread_idx.x
    scratch[tid] = input[tid]
    barrier()
    output[tid] = scratch[3 - tid]
