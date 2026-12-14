fn positive_ratio(numerator: i32, denominator: i32) -> i32 {
    assert!(denominator > 0, "denominator must be positive");
    numerator / denominator
}

fn main() {
    let ratio = positive_ratio(10, 2);
    assert_eq!(ratio, 5);
    println!("{ratio}");
}
