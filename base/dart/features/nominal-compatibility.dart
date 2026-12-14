class Account {
  final int id;
  const Account(this.id);
}

class Customer {
  final int id;
  const Customer(this.id);
}

String closeAccount(Account account) => 'closed-${account.id}';

void main() {
  print(closeAccount(const Account(1)));
  // closeAccount(const Customer(1)); // Compile-time error: Customer is not Account.
}
