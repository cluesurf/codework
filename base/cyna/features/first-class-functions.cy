fn add_one(x: i32): i32 {
    return x + 1;
}

fn square(x: i32): i32 {
    return x * x;
}

fn main(): i32 {
    const ops: [2]fn(i32): i32 = [add_one, square];
    var value: i32 = 3;
    for op in ops {
        value = op(value);
    }
    return if value == 16 { 0 } else { 1 };
}
