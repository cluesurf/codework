fn main() {
    let base = 10;
    let next = base + 5;
    let mut counter = 0;
    counter += 2;
    assert_eq!(next, 15);
    assert_eq!(counter, 2);
}
