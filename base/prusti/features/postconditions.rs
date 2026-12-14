use prusti_contracts::*;

#[requires(x > i32::MIN)]
#[ensures(result >= 0 && (result == x || result == -x))]
fn abs_val(x: i32) -> i32 {
    if x < 0 { -x } else { x }
}

fn main() {
    assert_eq!(abs_val(-7), 7);
    assert_eq!(abs_val(4), 4);
}
