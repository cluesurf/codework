# pragma version ^0.4.0

CREATED: constant(uint8) = 0
FUNDED: constant(uint8) = 1
RELEASED: constant(uint8) = 2
REFUNDED: constant(uint8) = 3

buyer: public(immutable(address))
seller: public(immutable(address))
arbiter: public(immutable(address))
amount: public(immutable(uint256))
state: public(uint8)


@deploy
def __init__(buyer_address: address, seller_address: address, arbiter_address: address, escrow_amount: uint256):
    buyer = buyer_address
    seller = seller_address
    arbiter = arbiter_address
    amount = escrow_amount
    self.state = CREATED


@external
def fund(deposit_amount: uint256):
    assert self.state == CREATED, "invalid_transition"
    assert msg.sender == buyer, "unauthorized"
    assert deposit_amount == amount, "invalid_amount"
    self.state = FUNDED


@external
def release():
    assert self.state == FUNDED, "invalid_transition"
    assert msg.sender == buyer or msg.sender == arbiter, "unauthorized"
    self.state = RELEASED


@external
def refund():
    assert self.state == FUNDED, "invalid_transition"
    assert msg.sender == seller or msg.sender == arbiter, "unauthorized"
    self.state = REFUNDED
