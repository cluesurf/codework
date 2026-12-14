#include <core.p4>

struct Account {
    bit<32> id;
}

struct Customer {
    bit<32> id;
}

bit<32> closeAccount(in Account account) {
    return account.id;
}

control NominalCompatibilityDemo(out bit<32> closedId) {
    apply {
        Account account = { id = 32w1 };
        // Passing Customer fails compile-time nominal type check
        closedId = closeAccount(account); // 1
    }
}
