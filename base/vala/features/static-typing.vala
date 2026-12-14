int line_total (int unit_price, int quantity) {
    return unit_price * quantity;
}

void main () {
    int total = line_total (15, 3);
    print ("%d\n", total);
    // line_total ("15", 3); // compile-time type error
}
