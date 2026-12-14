fn sumPositive() -> i32 {
    let items = array<i32, 5>(3, -1, 4, -2, 5);
    var total: i32 = 0;
    for (var i = 0u; i < 5u; i = i + 1u) {
        if (items[i] < 0) {
            continue;
        }
        total += items[i];
    }
    return total;
}
