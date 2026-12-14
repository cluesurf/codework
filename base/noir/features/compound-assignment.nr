fn bump_slot<Env>(mut counts: [u32; 2], get_index: fn[Env]() -> u32) -> [u32; 2] {
    counts[get_index()] += 5;
    counts
}

#[test]
fn test_compound_assignment() {
    let mut call_counter: u32 = 0;
    let get_index = || -> u32 {
        call_counter += 1;
        1
    };

    let updated = bump_slot([10, 20], get_index);
    assert_eq(updated, [10, 25]);
    assert_eq(call_counter, 1);
}
