record Account
  id: Int
end

record Customer
  id: Int
end

cell closeAccount(account: Account) -> Int
  return account.id
end

cell main() -> Int
  let account = Account(id: 1)
  # closeAccount(Customer(id: 1)) is rejected by nominal typing
  return closeAccount(account)
end
