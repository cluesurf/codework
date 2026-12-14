// Distinct nominal structs Account and Customer cannot be substituted
struct Account {
  1: required i64 id,
}

struct Customer {
  1: required i64 id,
}

service AccountService {
  void closeAccount(1: required Account account),
}
