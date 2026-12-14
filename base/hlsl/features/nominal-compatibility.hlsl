struct Account {
    int id;
};

struct Customer {
    int id;
};

int closeAccount(Account account) {
    return account.id;
}

RWStructuredBuffer<int> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    Account account = { 1 };
    Customer customer = { 1 };
    results[0] = closeAccount(account);
    // closeAccount(customer); // Compile error: Customer is not Account.
    results[1] = customer.id;
}
