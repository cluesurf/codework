class Account {
    has Int $.id;
}

class Customer {
    has Int $.id;
}

sub closeAccount(Account:D $account --> Str) {
    "closed-{$account.id}"
}

say closeAccount(Account.new(id => 1));
# closeAccount(Customer.new(id => 1)); # Type check failed: expected Account
