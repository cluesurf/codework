fn add_five(cell: &mut i32) {
    *cell += 5;
}

#[test]
fn test_mutable_references() {
    let mut backing: i32 = 10;
    let total: &mut i32 = &mut backing;
    add_five(total);
    assert_eq(*total, 15);
}
