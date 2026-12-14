fn addOne(x: i32) -> i32 {
    return x + 1;
}

fn square(x: i32) -> i32 {
    return x * x;
}

fn main() {
    let ops = [addOne, square];
    var value = 3;
    for op in ops {
        value = op(value);
    }
    print(value); // 16
}
