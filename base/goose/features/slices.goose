fn sumRange(values: i32[:]) -> i32 {
    var total = 0;
    for item in values {
        total = total + item;
    }
    return total;
}

fn main() {
    let data = [10, 20, 30, 40, 50];
    let middle: i32[:] = data[1..4];
    print(sumRange(middle)); // 90
}
