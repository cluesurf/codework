schema Account:
    id: int

schema Customer:
    id: int

closeAccount = lambda account: Account -> str {
    "closed-${account.id}"
}

assert closeAccount(Account { id = 1 }) == "closed-1"
# closeAccount(Customer { id = 1 })  # type error: expected Account, got Customer
