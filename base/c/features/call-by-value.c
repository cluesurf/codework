#include <stdio.h>

static int addTenLocally(int amount) {
    amount = amount + 10;
    return amount;
}

int main(void) {
    int price = 50;
    int updated = addTenLocally(price);
    printf("returned=%d price=%d\n", updated, price);
    return 0;
}
