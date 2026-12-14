fn parity(value: i32) -> ByteArray {
    let label = if value % 2 == 0 {
        "even"
    } else {
        "odd"
    };
    label
}

fn main() {
    assert_eq!(parity(4), "even");
    assert_eq!(parity(7), "odd");
}
