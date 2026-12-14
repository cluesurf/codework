#[kani::proof]
fn verify_nonlexical_lifetimes() {
    let mut items = vec![10, 20];
    let first = &items[0];
    assert_eq!(*first, 10);
    // The shared borrow `first` ends at its last use, permitting mutation in the same block.
    items.push(30);
    assert_eq!(items, vec![10, 20, 30]);
}
