fn largest<T: Ord>(first: T, second: T) -> T {
    if first >= second { first } else { second }
}

struct Token;

#[kani::proof]
fn verify_bounded_parameters() {
    let _token = Token;
    // largest(Token, Token) fails compilation because `Token` does not implement `Ord`.
    assert_eq!(largest(7, 12), 12);
    assert_eq!(largest("apple", "pear"), "pear");

    let first: i32 = kani::any();
    let second: i32 = kani::any();
    let top = largest(first, second);
    assert!(top >= first && top >= second);
}
