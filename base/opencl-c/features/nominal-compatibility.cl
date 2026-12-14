struct Account {
    int id;
};

struct Customer {
    int id;
};

static int close_account(struct Account account) {
    return account.id;
}

__kernel void nominal_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        struct Account acct = {1};
        struct Customer cust = {1};
        (void)cust;
        // close_account(cust); // Compile-time type error: incompatible struct types.
        out[0] = close_account(acct);
    }
}
