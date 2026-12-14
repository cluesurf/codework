fn add_one(x: int) -> int { return x + 1; }
fn square(x: int) -> int { return x * x; }

fn run_pipeline() -> int {
    let operations: [fn(int) -> int] = [add_one, square];
    let mut value = 3;
    for step in operations {
        value = step(value);
    }
    return value;
}
