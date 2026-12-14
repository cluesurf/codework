class Account {
    int id;
    Account(int id) { this.id = id; }
}

class Customer {
    int id;
    Customer(int id) { this.id = id; }
}

int closeAccount(const Account &in account) {
    return account.id;
}

void main() {
    Account acc(1);
    Customer cust(1);
    print(closeAccount(acc) + "\n");
    // closeAccount(cust); // compile-time error: Customer is not Account
}
