fn main() {
    let mut items = vec![10, 20];
    let first = &items[0];
    assert_eq!(*first, 10);
    // The shared borrow `first` ends at its final use above, so mutation compiles.
    items.push(30);
    assert_eq!(items, vec![10, 20, 30]);
}
