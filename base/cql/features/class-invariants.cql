typeside Ty = literal {
  imports sql
  java_functions
    nonNeg : Integer -> Boolean = "return input[0] >= 0;"
}

schema Bank = literal : Ty {
  entities Account
  attributes balance : Account -> Integer
}

constraints AccountInvariant = literal : Bank {
  forall a:Account -> where nonNeg(a.balance) = true
}

instance Acct = literal : Bank {
  generators a : Account
  equations a.balance = 50
}

command verify = check AccountInvariant Acct
