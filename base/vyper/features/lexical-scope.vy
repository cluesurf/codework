# pragma version ^0.4.0

BASE: constant(uint256) = 10

@internal
@pure
def add_base(x: uint256) -> uint256:
    return x + BASE

@external
@pure
def run_caller() -> uint256:
    local_base: uint256 = 100
    assert local_base == 100
    return self.add_base(5)
