fn sumPositive() -> i32 {
    let items = [3, -1, 4, -2, 5];
    var total = 0;
    for item in items {
        if item < 0 {
            continue;
        }
        total = total + item;
    }
    return total;
}

fn main() {
    print(sumPositive()); // 12
}
