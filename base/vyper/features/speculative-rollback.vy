# pragma version ^0.4.0

total: public(uint256)

@deploy
def __init__():
    self.total = 10

@external
def try_increment(allow: bool):
    self.total += 5
    assert allow, "guard failed: state write rolled back"
