class Account {
  int id;
  Account(int id) { this.id = id; }
}

class Customer {
  int id;
  Customer(int id) { this.id = id; }
}

String closeAccount(Account account) {
  return "closed:" + account.id;
}
