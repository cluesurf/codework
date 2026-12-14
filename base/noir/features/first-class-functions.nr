fn add_one(x: i32) -> i32 {
    x + 1
}

fn square(x: i32) -> i32 {
    x * x
}

fn apply_all<let N: u32>(operations: [fn(i32) -> i32; N], initial: i32) -> i32 {
    let mut current = initial;
    for operation in operations {
        current = operation(current);
    }
    current
}

#[test]
fn test_first_class_functions() {
    let pipeline: [fn(i32) -> i32; 2] = [add_one, square];
    assert_eq(apply_all(pipeline, 3), 16);
}
