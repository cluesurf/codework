#include <cstdio>
#include <string>

class BankAccount {
public:
    BankAccount(std::string owner, int balance)
        : owner_(std::move(owner)), balance_(balance) {}

    int deposit(int amount) {
        balance_ += amount;
        return balance_;
    }

    int balance() const { return balance_; }

private:
    std::string owner_;
    int balance_;
};

int main() {
    BankAccount alice{"Alice", 100};
    BankAccount bob{"Bob", 20};
    int updated = alice.deposit(50);
    std::printf("alice=%d bob=%d\n", updated, bob.balance());
}
