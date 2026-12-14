fn apply_to_ten(transform: impl Fn(i32) -> i32) -> i32 {
    transform(10)
}

fn main() {
    let incremented = apply_to_ten(|value| value + 1);
    let doubled = apply_to_ten(|value| value * 2);
    assert_eq!(incremented, 11);
    assert_eq!(doubled, 20);
    println!("{incremented} {doubled}");
}
