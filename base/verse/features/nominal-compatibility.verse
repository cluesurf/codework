account := class:
    Id : int

customer := class:
    Id : int

CloseAccount(Target : account) : string =
    "closed-{Target.Id}"

RunNominalCompatibility() : string =
    Acct := account{Id := 1}
    # CloseAccount(customer{Id := 1}) is a compile-time type error.
    CloseAccount(Acct)
