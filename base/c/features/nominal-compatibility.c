#include <stddef.h>
#include <stdio.h>

typedef struct { int id; } Account;
typedef struct { int id; } Customer;

static void closeAccount(Account account, char *buffer, size_t capacity) {
    snprintf(buffer, capacity, "closed-%d", account.id);
}

int main(void) {
    Account account = {1};
    Customer customer = {1};
    char status[32];

    closeAccount(account, status, sizeof(status));
    // closeAccount(customer, status, sizeof(status)); // Compile-time type error.
    (void)customer;
    printf("%s\n", status);
    return 0;
}
