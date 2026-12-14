#version 460 core

struct Account {
    int id;
};

struct Customer {
    int id;
};

int closeAccount(Account account) {
    return account.id;
}

int runNominalCheck() {
    Account acc = Account(1);
    // closeAccount(Customer(1)); // compile error: distinct nominal struct types
    return closeAccount(acc);
}
