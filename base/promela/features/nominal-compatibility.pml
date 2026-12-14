typedef Account {
  int id;
};

typedef Customer {
  int id;
};

proctype closeAccount(Account acc) {
  assert(acc.id > 0);
}

init {
  Account acc;
  acc.id = 1;
  run closeAccount(acc);
}
