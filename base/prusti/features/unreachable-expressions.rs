fn parity_label(number: i32) -> &'static str {
    match number.rem_euclid(2) {
        0 => "even",
        1 => "odd",
        _ => unreachable!("remainder modulo 2 is always 0 or 1"),
    }
}

fn main() {
    assert_eq!(parity_label(4), "even");
    assert_eq!(parity_label(7), "odd");
}
