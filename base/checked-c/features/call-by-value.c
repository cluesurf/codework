#include <stdchecked.h>
#include <stdio.h>

int add_ten_locally(int amount) _Checked {
    amount = amount + 10;
    return amount;
}

int main(void) {
    int price = 50;
    int updated = add_ten_locally(price);
    printf("updated=%d price=%d\n", updated, price);
    return 0;
}
