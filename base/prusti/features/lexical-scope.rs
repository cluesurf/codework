fn invoke_with_local_shadow<F: Fn(i32) -> i32>(operation: F) -> i32 {
    let base = 100;
    let _ = base;
    operation(5)
}

fn main() {
    let base = 10;
    let add_base = |x: i32| x + base;
    assert_eq!(invoke_with_local_shadow(add_base), 15);
}
