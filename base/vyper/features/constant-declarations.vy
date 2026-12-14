# pragma version ^0.4.0

MAX_RETRIES: constant(uint256) = 3

@external
@pure
def total_attempts(extra: uint256) -> uint256:
    return MAX_RETRIES + extra
