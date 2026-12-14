# pragma version ^0.4.0

@internal
@pure
def _line_total(unit_price: uint256, quantity: uint256) -> uint256:
    return unit_price * quantity

@external
@pure
def line_total(unit_price: uint256, quantity: uint256) -> uint256:
    return self._line_total(unit_price, quantity)

@external
@pure
def check_total() -> uint256:
    return self._line_total(15, 3)
