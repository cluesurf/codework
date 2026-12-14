typedef Account { int id }
typedef Customer { int id }

proctype CloseAccount(Account acc) {
  assert(acc.id > 0)
}

init {
  Account a;
  a.id = 1;
  // Passing Customer to CloseAccount fails Spin type checking
  run CloseAccount(a)
}
