# pragma version ^0.4.0

scores: public(uint256[3])

@external
def update_persistent():
    self.scores[0] = 99

@external
@view
def preview_copy(offset: uint256) -> uint256:
    scores_copy: uint256[3] = self.scores
    scores_copy[0] = 50 + offset
    return scores_copy[0]
