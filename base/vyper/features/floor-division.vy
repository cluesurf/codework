# pragma version ^0.4.0

@external
@pure
def floor_div_examples() -> (int256, int256):
    pos_quot: int256 = 7 // 2
    neg_quot: int256 = -7 // 2
    return pos_quot, neg_quot
