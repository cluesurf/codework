sig Account {
  id: one Int
}

sig Customer {
  id: one Int
}

pred closeAccount[account: Account] {
  account.id > 0
}

// Alloy checks sig names nominally: Customer is disjoint from Account
run { some a: Account | closeAccount[a] } for 2, 4 Int
