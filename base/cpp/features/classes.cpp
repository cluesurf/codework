#include <iostream>
#include <string>

class BankAccount {
    std::string owner;
    int currentBalance;

public:
    BankAccount(std::string accountOwner, int initialBalance)
        : owner(std::move(accountOwner)), currentBalance(initialBalance) {}

    int deposit(int amount) {
        currentBalance += amount;
        return currentBalance;
    }

    int balance() const { return currentBalance; }
    const std::string& name() const { return owner; }
};

int main() {
    BankAccount alice{"Alice", 100};
    BankAccount bob{"Bob", 20};
    std::cout << alice.name() << '=' << alice.deposit(50) << ' '
              << bob.name() << '=' << bob.balance() << '\n';
}
