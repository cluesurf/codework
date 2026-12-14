# pragma version ^0.4.0

@internal
@pure
def add(a: uint256, b: uint256) -> uint256:
    return a + b

@external
@pure
def test_add() -> bool:
    assert self.add(2, 3) == 5, "expected 2 + 3 == 5"
    return True
