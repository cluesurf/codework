fn sumSlice(values: i32[:]) -> i32 {
    var total = 0;
    for item in values {
        total = total + item;
    }
    return total;
}

fn main() {
    var data = [10, 20, 30, 40, 50];
    let middle: i32[:] = data[1..4];
    let total = sumSlice(middle);
    let sameOrigin = &middle[0] == &data[1];
    print(total, " ", sameOrigin); // 90 true
}
