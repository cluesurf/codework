fn make_adder(step: i32): fn(i32): i32 {
    return fn(x: i32): i32 {
        return x + step;
    };
}

fn main(): i32 {
    const add_five = make_adder(5);
    return if add_five(7) == 12 { 0 } else { 1 };
}
