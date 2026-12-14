int add_ten_locally (int amount) {
    amount = amount + 10;
    return amount;
}

void main () {
    int price = 50;
    int updated = add_ten_locally (price);
    print ("returned=%d price=%d\n", updated, price);
}
