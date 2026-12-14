# pragma version ^0.4.0

scores: public(HashMap[String[16], uint256])

@external
def update_scores() -> uint256:
    self.scores["ada"] = 95
    self.scores["lin"] = 88
    self.scores["sam"] = 91
    self.scores["lin"] = 92
    return self.scores["lin"]
