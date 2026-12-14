fn add_one(x: int) -> int {
    return x + 1;
}

fn square(x: int) -> int {
    return x * x;
}

fn apply_all(ops: [fn(int) -> int], initial: int) -> int {
    let mut current: int = initial;
    for op in ops {
        current = op(current);
    }
    return current;
}

fn main() {
    let pipeline = [add_one, square];
    print(apply_all(pipeline, 3));
}
