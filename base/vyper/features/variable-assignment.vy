# pragma version ^0.4.0

@external
@pure
def update_score() -> uint256:
    score: uint256 = 10
    score = score + 15
    score = 40
    return score
