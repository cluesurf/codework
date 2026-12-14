int add_ten_locally(int amount) {
    amount = amount + 10;
    return amount;
}

int main() {
    int price = 50;
    int updated = add_ten_locally(price);
    write("returned=%d price=%d\n", updated, price);
    return 0;
}
