type
  Account = object
    id: int
  Customer = object
    id: int

proc closeAccount(account: Account): string =
  "closed-" & $account.id

echo closeAccount(Account(id: 1))
# closeAccount(Customer(id: 1)) fails at compile time.
