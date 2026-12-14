fun sumPositive(): Int {
    let items: map<Int, Int> = emptyMap();
    items.set(0, 3);
    items.set(1, -1);
    items.set(2, 4);
    items.set(3, -2);
    items.set(4, 5);
    let total: Int = 0;
    foreach (_, val in items) {
        if (val >= 0) {
            total += val;
        }
    }
    return total;
}
