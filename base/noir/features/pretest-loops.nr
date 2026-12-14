// `while` loops require `unconstrained` because ACIR circuits need static bounds.
unconstrained fn halvings(mut n: u32) -> u32 {
    let mut steps: u32 = 0;
    while n > 1 {
        n /= 2;
        steps += 1;
    }
    steps
}

#[test]
unconstrained fn test_pretest_loops() {
    assert_eq(halvings(16), 4);
    assert_eq(halvings(1), 0);
}
