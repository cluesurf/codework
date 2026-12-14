// `continue` is supported in unconstrained Brillig functions.
unconstrained fn sum_positive<let N: u32>(items: [i32; N]) -> i32 {
    let mut total: i32 = 0;
    for item in items {
        if item < 0 {
            continue;
        }
        total += item;
    }
    total
}

#[test]
unconstrained fn test_continue() {
    assert_eq(sum_positive([3, -1, 4, -2, 5]), 12);
    assert_eq(sum_positive([-5, -1]), 0);
}
