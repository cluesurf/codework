import std.stdio : writeln;

int addTenLocally(int amount) {
    amount = amount + 10;
    return amount;
}

void main() {
    int price = 50;
    int updated = addTenLocally(price);
    writeln(updated, " ", price);
}
