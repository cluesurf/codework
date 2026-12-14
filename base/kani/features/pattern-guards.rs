fn compare_pair(pair: (i32, i32)) -> &'static str {
    match pair {
        (first, second) if first == second => "equal",
        (first, second) if first > second => "greater",
        _ => "less",
    }
}

#[kani::proof]
fn verify_pattern_guards() {
    assert_eq!(compare_pair((3, 3)), "equal");
    assert_eq!(compare_pair((5, 2)), "greater");
    assert_eq!(compare_pair((1, 4)), "less");

    let first: i32 = kani::any();
    let second: i32 = kani::any();
    assert_eq!(compare_pair((first, second)) == "equal", first == second);
}
