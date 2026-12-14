# pragma version ^0.4.0

@internal
@pure
def _checked_add_u8(a: uint8, b: uint8) -> uint8:
    # Reverts automatically if a + b exceeds 255.
    return a + b

@external
@pure
def checked_add_u8(a: uint8, b: uint8) -> uint8:
    return self._checked_add_u8(a, b)

@external
@pure
def safe_example() -> uint8:
    return self._checked_add_u8(200, 50)
