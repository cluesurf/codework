fn main() {
    let items = [1, 2, 3];
    let doubled: Vec<_> = items.iter().map(|n| n * 2).collect();
    let total: i32 = doubled.iter().sum();
    assert_eq!(doubled, vec![2, 4, 6]);
    assert_eq!(total, 12);
}
