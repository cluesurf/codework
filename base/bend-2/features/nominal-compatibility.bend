import Base

type Account:
  case MkAccount:
    id: U64

type Customer:
  case MkCustomer:
    id: U64

def close_account(account: Account) -> String:
  match account:
    case MkAccount{id}:
      "closed-" ++ U64.to_string(id)

def main() -> String:
  # Passing `MkCustomer{1}` is rejected at compile time because types are nominal.
  close_account(MkAccount{1})
