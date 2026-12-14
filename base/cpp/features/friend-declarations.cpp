#include <iostream>

class Vault {
    int secret_code;
    friend int audit_vault(const Vault& vault);

public:
    explicit Vault(int code) : secret_code(code) {}
};

int audit_vault(const Vault& vault) {
    return vault.secret_code;
}

int main() {
    Vault vault{7419};
    // Direct external access `vault.secret_code` is rejected as private.
    std::cout << audit_vault(vault) << '\n';
}
