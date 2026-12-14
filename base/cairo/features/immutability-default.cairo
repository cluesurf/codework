fn main() {
    let base: u32 = 10;
    let next = base + 5;

    let mut count: u32 = 0;
    count += 1;
    count += 1;

    assert_eq!(base, 10);
    assert_eq!(next, 15);
    assert_eq!(count, 2);
}
