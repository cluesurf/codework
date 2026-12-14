use prusti_contracts::*;

#[requires(b != 0)]
#[requires(!(a == i32::MIN && b == -1))]
fn safe_div(a: i32, b: i32) -> i32 {
    a / b
}

fn checked_div(a: i32, b: i32) -> Option<i32> {
    if b != 0 && !(a == i32::MIN && b == -1) {
        Some(safe_div(a, b))
    } else {
        None
    }
}

fn main() {
    // An unguarded call `safe_div(10, 0)` is rejected by Prusti's precondition check.
    assert_eq!(checked_div(10, 2), Some(5));
    assert_eq!(checked_div(10, 0), None);
}
