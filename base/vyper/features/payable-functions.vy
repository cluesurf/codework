# pragma version ^0.4.0

balance: public(uint256)

@external
@payable
def deposit():
    self.balance += msg.value

@external
@pure
def ping() -> uint256:
    return 1
