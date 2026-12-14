fn parity_label(value: i64) -> &'static str {
    let label = if value % 2 == 0 { "even" } else { "odd" };
    label
}

fn main() {
    assert_eq!(parity_label(4), "even");
    assert_eq!(parity_label(7), "odd");
}
