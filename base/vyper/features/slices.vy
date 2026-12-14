# pragma version ^0.4.0

@external
@pure
def sum_middle_slice() -> uint256:
    data: Bytes[5] = b"\x0a\x14\x1e\x28\x32"
    mid: Bytes[3] = slice(data, 1, 3)
    total: uint256 = 0
    for i: uint256 in range(3):
        total += convert(slice(mid, i, 1), uint8)
    return total
