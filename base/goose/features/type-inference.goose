fn doubledSum() -> i32 {
    let values = [1, 2, 3];
    var total = 0;
    for item in values {
        let doubled = item * 2;
        total = total + doubled;
    }
    return total;
}

fn main() {
    print(doubledSum()); // 12
}
