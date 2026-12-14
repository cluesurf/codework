fn fail(message: ByteArray) -> never {
    panic!("{message}")
}

fn require_positive(number: i32) -> i32 {
    if number > 0 {
        number
    } else {
        fail("expected positive integer")
    }
}

fn main() {
    assert_eq!(require_positive(8), 8);
}
