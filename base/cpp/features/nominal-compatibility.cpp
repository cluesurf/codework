#include <iostream>
#include <string>

struct Account {
    int id;
};

struct Customer {
    int id;
};

std::string closeAccount(Account account) {
    return "closed-" + std::to_string(account.id);
}

int main() {
    // closeAccount(Customer{1}); // compile error: no viable conversion from Customer to Account
    std::cout << closeAccount(Account{1}) << '\n';
}
