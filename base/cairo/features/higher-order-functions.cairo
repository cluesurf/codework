use core::ops::Fn;

fn apply_twice<F, +Drop<F>, +Fn<F, (i32,)>[Output: i32]>(
    operation: F,
    value: i32,
) -> i32 {
    let first = operation(value);
    operation(first)
}

fn main() {
    assert_eq!(apply_twice(|x: i32| x + 3, 4), 10);
    assert_eq!(apply_twice(|x: i32| x * 2, 3), 12);
}
