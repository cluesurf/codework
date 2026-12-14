# pragma version ^0.4.0

@external
@pure
def bitwise_ops() -> (uint8, uint8, uint8, uint8):
    mask_a: uint8 = 0b1100
    mask_b: uint8 = 0b1010
    and_bits: uint8 = mask_a & mask_b
    or_bits: uint8 = mask_a | mask_b
    xor_bits: uint8 = mask_a ^ mask_b
    not_bits: uint8 = (~mask_a) & 0b1111
    return and_bits, or_bits, xor_bits, not_bits
