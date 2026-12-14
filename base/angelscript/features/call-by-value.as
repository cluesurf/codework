int addTenLocally(int amount) {
    amount = amount + 10;
    return amount;
}

void main() {
    int price = 50;
    int adjusted = addTenLocally(price);
    print("adjusted=" + adjusted + " price=" + price + "\n");
}
