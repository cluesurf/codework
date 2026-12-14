# pragma version ^0.4.0

@external
@pure
def check_radix() -> bool:
    bin_val: uint256 = 0b101010
    oct_val: uint256 = 0o52
    hex_val: uint256 = 0x2A
    return bin_val == 42 and oct_val == 42 and hex_val == 42
