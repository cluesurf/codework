# pragma version ^0.4.0

@external
@pure
def in_range(score: int256) -> bool:
    return 0 < score <= 100
