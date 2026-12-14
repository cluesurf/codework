// Early `return` inside loops runs in unconstrained Brillig functions.
unconstrained fn first_even<let N: u32>(numbers: [i32; N]) -> i32 {
    for value in numbers {
        if value % 2 == 0 {
            return value;
        }
    }
    -1
}

#[test]
unconstrained fn test_early_return() {
    assert_eq(first_even([1, 3, 8, 10]), 8);
    assert_eq(first_even([1, 3, 5]), -1);
}
