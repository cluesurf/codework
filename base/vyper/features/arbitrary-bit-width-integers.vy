# pragma version ^0.4.0

@external
@pure
def narrow_widths() -> (uint24, int40, uint8):
    wide_u24: uint24 = 12 + 7
    signed_i40: int40 = -2048
    u5_sum: uint8 = 12 + 7
    assert u5_sum < 32, "u5 overflow"
    return wide_u24, signed_i40, u5_sum
