#pragma strict_types

int line_total(int unit_price, int quantity) {
    return unit_price * quantity;
}

int main() {
    write("%d\n", line_total(15, 3));
    return 0;
}
