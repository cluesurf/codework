# pragma version ^0.4.0

@external
@pure
def scoped_totals() -> (uint256, uint256):
    total: uint256 = 10
    inner_total: uint256 = 0
    if True:
        branch_total: uint256 = 25
        inner_total = branch_total
    return inner_total, total
