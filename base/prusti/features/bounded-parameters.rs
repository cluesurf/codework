fn largest<T: Ord>(first: T, second: T) -> T {
    if first >= second { first } else { second }
}

struct Token;

fn main() {
    let _unordered = Token;
    // Calling `largest(Token, Token)` is rejected because `Token` does not implement `Ord`.
    assert_eq!(largest(7, 12), 12);
    assert_eq!(largest("apple", "pear"), "pear");
}
