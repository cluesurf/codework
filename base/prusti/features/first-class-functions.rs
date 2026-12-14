fn add_one(value: i32) -> i32 {
    value + 1
}

fn square(value: i32) -> i32 {
    value * value
}

fn apply_all(operations: &[fn(i32) -> i32], initial: i32) -> i32 {
    let mut current = initial;
    for operation in operations {
        current = operation(current);
    }
    current
}

fn main() {
    let pipeline: [fn(i32) -> i32; 2] = [add_one, square];
    assert_eq!(apply_all(&pipeline, 3), 16);
}
