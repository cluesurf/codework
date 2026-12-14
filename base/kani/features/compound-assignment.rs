fn bump_slot<F: FnMut() -> usize>(counts: &mut [i32], mut get_index: F) {
    counts[get_index()] += 5;
}

#[kani::proof]
fn verify_compound_assignment() {
    let mut counts = [10, 20];
    let mut call_counter = 0;
    bump_slot(&mut counts, || {
        call_counter += 1;
        1
    });
    assert_eq!(counts, [10, 25]);
    assert_eq!(call_counter, 1);
}
