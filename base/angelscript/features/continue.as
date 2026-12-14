int sumPositive(const array<int> &in items) {
    int total = 0;
    for (uint i = 0; i < items.length(); i++) {
        if (items[i] < 0) {
            continue;
        }
        total += items[i];
    }
    return total;
}

void main() {
    array<int> items = { 3, -1, 4, -2, 5 };
    print(sumPositive(items) + "\n");
}
