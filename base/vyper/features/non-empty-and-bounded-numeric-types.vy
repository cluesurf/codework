# pragma version ^0.4.0

MAX_PERCENT: constant(uint8) = 100

@internal
@pure
def make_percentage(raw: uint8) -> uint8:
    assert raw <= MAX_PERCENT, "percentage out of 0..100"
    return raw

@external
@pure
def scale_score(raw: uint8) -> uint256:
    p: uint8 = self.make_percentage(raw)
    return convert(p, uint256) * 10
