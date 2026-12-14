use prusti_contracts::*;

#[requires(denominator > 0)]
#[requires(!(numerator == i32::MIN && denominator == -1))]
fn positive_ratio(numerator: i32, denominator: i32) -> i32 {
    assert!(denominator > 0, "denominator must be positive");
    numerator / denominator
}

fn main() {
    assert_eq!(positive_ratio(10, 2), 5);
}
