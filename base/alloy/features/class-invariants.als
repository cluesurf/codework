open util/integer

sig Account {
  var balance: one Int
}

fact init { all a: Account | a.balance = 0 }

pred deposit[a: Account, n: Int] {
  n >= 0 and a.balance' = add[a.balance, n]
}

pred withdraw[a: Account, n: Int] {
  n >= 0 and n <= a.balance and a.balance' = sub[a.balance, n]
}

fact transitions {
  always (all a: Account | (some n: Int | deposit[a, n] or withdraw[a, n]) or a.balance' = a.balance)
}

assert nonNegativeBalance { always (all a: Account | a.balance >= 0) }
check nonNegativeBalance for 2 Account, 5 Int, 4 steps
