#include <cstdio>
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
    // closeAccount(Customer{1}); // Compile error: Customer is not convertible to Account
    std::printf("%s\n", closeAccount(Account{1}).c_str());
}
