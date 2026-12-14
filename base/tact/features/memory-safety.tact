fun sumValues(values: map<Int, Int>): Int {
    let total: Int = 0;
    foreach (_, v in values) {
        total += v;
    }
    return total;
}

fun safeMutation(): Int {
    let owned: map<Int, Int> = emptyMap();
    owned.set(0, 10);
    owned.set(1, 20);
    let total: Int = sumValues(owned);
    owned.set(2, 30);
    return total;
}
