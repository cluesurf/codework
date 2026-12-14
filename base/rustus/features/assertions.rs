#[rustus::compile]
pub fn positive_ratio(numerator: i64, denominator: i64) -> i64 {
    rustus_prelude::require!(denominator > 0, "denominator must be positive");
    numerator / denominator
}

fn main() {
    assert_eq!(positive_ratio(20, 4), 5);
}
