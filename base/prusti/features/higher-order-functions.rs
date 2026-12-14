fn apply_twice<F: Fn(i32) -> i32>(operation: F, value: i32) -> i32 {
    operation(operation(value))
}

fn main() {
    assert_eq!(apply_twice(|x| x + 3, 4), 10);
    assert_eq!(apply_twice(|x| x * 2, 3), 12);
}
