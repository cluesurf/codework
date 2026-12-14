# pragma version ^0.4.0

@external
@pure
def shift_ops() -> (uint32, int32, uint32):
    left: uint32 = 3 << 2
    arith_right: int32 = -16 >> 2
    raw_bits: uint32 = 0xFFFFFFF0
    logical_right: uint32 = raw_bits >> 2
    return left, arith_right, logical_right
