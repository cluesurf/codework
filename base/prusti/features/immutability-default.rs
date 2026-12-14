fn main() {
    let base = 10;
    let next = base + 5;

    let mut count = 0;
    count += 1;
    count += 1;

    assert_eq!((base, next, count), (10, 15, 2));
}
