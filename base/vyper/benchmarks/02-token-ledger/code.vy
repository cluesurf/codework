# pragma version ^0.4.0

owner: public(immutable(address))
total_supply: public(uint256)
balances: HashMap[address, uint256]


@deploy
def __init__():
    owner = msg.sender
    self.total_supply = 0


@external
@view
def balance_of(account: address) -> uint256:
    return self.balances[account]


@external
def mint(recipient: address, amount: uint256):
    assert msg.sender == owner, "unauthorized"
    assert recipient != empty(address), "zero_address"
    assert amount > 0, "zero_amount"
    self.balances[recipient] += amount
    self.total_supply += amount


@external
def transfer(recipient: address, amount: uint256) -> bool:
    assert recipient != empty(address), "zero_address"
    assert amount > 0, "zero_amount"
    sender_balance: uint256 = self.balances[msg.sender]
    assert sender_balance >= amount, "insufficient_balance"
    self.balances[msg.sender] = sender_balance - amount
    self.balances[recipient] += amount
    return True
