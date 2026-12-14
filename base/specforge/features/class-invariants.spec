spec "account-invariant" {
  version "0.1.0"
}

use "@specforge/formal"

type account "Bank account holding non-negative integer balance" {
  status verified
}

behavior deposit "Add positive amount n to account balance" {
  status   verified
  contract "Requires n >= 0; increases balance by n"
  types    [account]
}

behavior withdraw "Subtract n from account balance when funds suffice" {
  status   verified
  contract "Requires 0 <= n <= balance; decreases balance by n"
  types    [account]
}

invariant non_negative_balance "Account balance never drops below zero" {
  status   verified
  enforced [deposit, withdraw]
  rule     "forall a: account. a.balance >= 0"

  verify formal "preserved by construction, deposit, and withdraw"
}
