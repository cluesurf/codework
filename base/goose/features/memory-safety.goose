fn sumSlice(values: const i32[:]) -> i32 {
    var total = 0;
    for item in values {
        total = total + item;
    }
    return total;
}

fn main() {
    var items: i32[>..] = [10, 20, 30];
    let before = sumSlice(items[:]);
    items.push(40);
    let after = sumSlice(items[:]);
    print(before, " ", after); // 60 100
}
