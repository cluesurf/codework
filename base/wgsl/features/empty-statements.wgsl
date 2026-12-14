fn sumNonZero(items: array<i32, 5>) -> i32 {
    var total: i32 = 0;
    for (var i = 0u; i < 5u; i = i + 1u) {
        if (items[i] == 0) {
            ;
        } else {
            total = total + items[i];
        }
    }
    return total;
}
