fn apply_twice(op: fn(int) -> int, value: int) -> int {
    return op(op(value));
}

fn main() {
    let added = apply_twice((x: int) => x + 3, 4);
    let doubled = apply_twice((x: int) => x * 2, 3);
    print(added);
    print(doubled);
}
