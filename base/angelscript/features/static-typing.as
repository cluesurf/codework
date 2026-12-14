int lineTotal(int unitPrice, int quantity) {
    return unitPrice * quantity;
}

void main() {
    int total = lineTotal(15, 3);
    // lineTotal("15", 3); // compile-time type error
    print(total + "\n");
}
