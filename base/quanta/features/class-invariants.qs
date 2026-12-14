contract Account {
  state {
    balance: i64;
  }

  invariant balance >= 0;

  genesis {
    balance = 0;
  }

  entry deposit(n: i64)
    writes(balance)
  {
    guard n > 0;
    balance = checked(balance + n);
  }

  entry withdraw(n: i64)
    writes(balance)
  {
    guard n > 0;
    guard balance >= n;
    balance = checked(balance - n);
  }
}
