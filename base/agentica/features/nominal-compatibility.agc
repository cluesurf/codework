struct Account
  id: Int
end

struct Customer
  id: Int
end

def close_account(account: Account) -> Int
  account.id
end

def main() -> Void
  puts(close_account(Account(id: 1)))
  # close_account(Customer(id: 1)) is rejected by nominal typing.
end
