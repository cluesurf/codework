# pragma version ^0.4.0

owner: public(immutable(address))
fee: public(uint256)

@deploy
def __init__():
    owner = msg.sender

@internal
@view
def _only_owner():
    assert msg.sender == owner, "caller is not owner"

@external
def set_fee(new_fee: uint256):
    self._only_owner()
    self.fee = new_fee
