function sum_powers_of_two() {
    var total = 0;
    for (var x = 1; x < 100; x *= 2) {
        total += x;
    }
    return total;
}
