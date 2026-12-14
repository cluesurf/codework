trait Ordered<T> {
    fn greater_or_equal(lhs: @T, rhs: @T) -> bool;
}

impl I32Ordered of Ordered<i32> {
    fn greater_or_equal(lhs: @i32, rhs: @i32) -> bool { *lhs >= *rhs }
}

impl ByteArrayOrdered of Ordered<ByteArray> {
    fn greater_or_equal(lhs: @ByteArray, rhs: @ByteArray) -> bool {
        let limit = if lhs.len() < rhs.len() { lhs.len() } else { rhs.len() };
        let mut index: usize = 0;
        while index < limit {
            let (left, right) = (lhs.at(index).unwrap(), rhs.at(index).unwrap());
            if left != right { return left > right; }
            index += 1;
        };
        lhs.len() >= rhs.len()
    }
}

#[derive(Drop)]
struct Token {}

fn largest<T, +Ordered<T>, +Drop<T>>(first: T, second: T) -> T {
    if Ordered::greater_or_equal(@first, @second) { first } else { second }
}

fn main() {
    assert_eq!(largest(7_i32, 12_i32), 12);
    assert_eq!(largest("apple", "pear"), "pear");
    let _token = Token {};
    // `largest(Token {}, Token {})` fails compilation: `Token` does not satisfy `Ordered`.
}
