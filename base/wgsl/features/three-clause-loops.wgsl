fn sumPowersOfTwo() -> i32 {
    var sum: i32 = 0;
    for (var x: i32 = 1; x < 100; x *= 2) {
        sum += x;
    }
    return sum;
}
