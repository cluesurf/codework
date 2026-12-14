#include <stdio.h>

static int line_total(int unit_price, int quantity) {
    return unit_price * quantity;
}

int main(void) {
    int total = line_total(15, 3);
    printf("%d\n", total);
    return 0;
}
