fn make_adder(step: int) -> fn(int) -> int {
    return |x: int| -> int { x + step };
}

fn main() -> int {
    let add_five = make_adder(5);
    return add_five(7);
}
