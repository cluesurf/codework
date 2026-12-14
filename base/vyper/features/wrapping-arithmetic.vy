# pragma version ^0.4.0

@external
@pure
def wrapping_u8() -> (uint8, uint8):
    wrapped_add: uint8 = unsafe_add(convert(250, uint8), convert(10, uint8))
    wrapped_sub: uint8 = unsafe_sub(convert(2, uint8), convert(5, uint8))
    return wrapped_add, wrapped_sub
