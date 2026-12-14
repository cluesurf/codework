fn fail(message: &str) -> ! {
    panic!("{message}");
}

fn require_positive(number: i32) -> i32 {
    if number > 0 {
        number
    } else {
        fail("number must be positive")
    }
}

fn main() {
    assert_eq!(require_positive(8), 8);
}
