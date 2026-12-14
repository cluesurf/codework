typeside Ty = literal {
  imports sql
}

schema Bank = literal : Ty {
  entities Account Customer
  attributes
    accountId : Account -> Integer
    customerId : Customer -> Integer
}

schema Closed = literal : Ty {
  entities ClosedAccount
  attributes id : ClosedAccount -> Integer
}

query CloseAccount = literal : Bank -> Closed {
  entity ClosedAccount -> { from a:Account attributes id -> a.accountId }
}
