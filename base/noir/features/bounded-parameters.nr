trait Ordered {
    fn comes_after(self, other: Self) -> bool;
}

impl Ordered for i32 {
    fn comes_after(self, other: i32) -> bool {
        self > other
    }
}

impl Ordered for [u8] {
    fn comes_after(self, other: [u8]) -> bool {
        self[0] > other[0]
    }
}

struct Token {}

fn largest<T>(first: T, second: T) -> T where T: Ordered {
    if first.comes_after(second) { first } else { second }
}

#[test]
fn test_bounded_parameters() {
    assert_eq(largest(7, 12), 12);
    assert_eq(
        largest("apple".as_bytes().as_slice(), "pear".as_bytes().as_slice()),
        "pear".as_bytes().as_slice(),
    );
    // largest(Token {}, Token {}); // compile error: Token does not implement Ordered
}
