#include <cstdio>

class Vault {
public:
    explicit Vault(int code) : secretCode_(code) {}
    friend int auditVault(const Vault& vault);

private:
    int secretCode_;
};

int auditVault(const Vault& vault) {
    return vault.secretCode_;
}

int main() {
    Vault vault{7419};
    // vault.secretCode_ fails compilation outside Vault and its friends.
    std::printf("%d\n", auditVault(vault));
}
