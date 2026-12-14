fn sumSquares() -> i32 {
    var total = 0;
    for i in 1..6 {
        total = total + i * i;
    }
    return total;
}

fn main() {
    print(sumSquares()); // 55
}
