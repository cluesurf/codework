# pragma version ^0.4.0

@external
@pure
def check_million() -> bool:
    one_million: uint256 = 1_000_000
    return one_million == 1000000
