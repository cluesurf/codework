fn main() {
    let greeting: ByteArray = "Hello, \"world\"\n";

    assert_eq!(greeting.len(), 15);
    assert_eq!(greeting.at(7), Option::Some(34_u8));
    assert_eq!(greeting.at(14), Option::Some(10_u8));
}
