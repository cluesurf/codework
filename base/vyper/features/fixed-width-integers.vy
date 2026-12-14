# pragma version ^0.4.0

@external
@pure
def fixed_widths() -> (int8, uint16, int64):
    small: int8 = 127
    port: uint16 = 65535
    counter: int64 = 1_000_000_000_000
    return small, port, counter
