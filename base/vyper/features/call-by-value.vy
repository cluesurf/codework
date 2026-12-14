# pragma version ^0.4.0

@internal
@pure
def add_ten_locally(amount: uint256) -> uint256:
    local_amount: uint256 = amount + 10
    return local_amount

@external
@pure
def inspect_price() -> (uint256, uint256):
    price: uint256 = 50
    updated: uint256 = self.add_ten_locally(price)
    return updated, price
