# pragma version ^0.4.0

struct Account:
    id: uint256

struct Customer:
    id: uint256

@internal
@pure
def close_account(account: Account) -> uint256:
    return account.id

@external
@pure
def verify_nominal() -> uint256:
    acct: Account = Account(id=1)
    return self.close_account(acct)
