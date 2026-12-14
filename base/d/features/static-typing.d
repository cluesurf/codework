import std.stdio : writeln;

int lineTotal(int unitPrice, int quantity) {
    return unitPrice * quantity;
}

void main() {
    writeln(lineTotal(15, 3));
}
