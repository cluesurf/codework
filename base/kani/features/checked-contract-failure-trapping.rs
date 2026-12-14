fn read_element(items: &[i32; 3], index: usize) -> i32 {
    items[index]
}

#[kani::proof]
fn verify_valid_index() {
    let items = [10, 20, 30];
    assert_eq!(read_element(&items, 1), 20);

    let index: usize = kani::any();
    kani::assume(index < items.len());
    let _ = read_element(&items, index);
}

#[kani::proof]
#[kani::should_panic]
fn verify_out_of_bounds_traps() {
    let items = [10, 20, 30];
    let _ = read_element(&items, 5);
}
