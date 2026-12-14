fn positive_ratio(numerator: i32, denominator: i32) -> i32 {
    assert!(denominator > 0, "denominator must be positive");
    numerator / denominator
}

fn main() {
    assert_eq!(positive_ratio(10, 2), 5);
}

#[test]
#[should_panic(expected: "denominator must be positive")]
fn test_zero_denominator_fails() {
    let _ = positive_ratio(10, 0);
}
