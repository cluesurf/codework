from dataclasses import dataclass

@dataclass(frozen=True)
class Account:
    id: int

@dataclass(frozen=True)
class Customer:
    id: int

def close_account(account: Account) -> int:
    if not isinstance(account, Account):
        raise TypeError("Expected Account")
    return account.id
