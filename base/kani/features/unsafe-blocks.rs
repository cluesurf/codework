fn read_unchecked(items: &[i32; 3], index: usize) -> i32 {
    // Dereferencing `*items.as_ptr().add(index)` outside `unsafe` is rejected (E0133).
    unsafe { *items.as_ptr().add(index) }
}

#[kani::proof]
fn verify_unsafe_blocks() {
    let items = [10, 20, 30];
    assert_eq!(read_unchecked(&items, 2), 30);

    let index: usize = kani::any();
    kani::assume(index < items.len());
    assert_eq!(read_unchecked(&items, index), items[index]);
}
