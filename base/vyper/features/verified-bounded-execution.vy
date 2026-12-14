# pragma version ^0.4.0

@external
@pure
def filter_header(header: uint8[8]) -> uint256:
    matched: uint256 = 0
    for i: uint256 in range(8):
        if header[i] != 0:
            matched += 1
    return matched
