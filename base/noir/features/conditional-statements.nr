unconstrained fn record_sign(n: i32, log: &mut [[u8]]) {
    if n > 0 {
        *log = (*log).push_back("pos".as_bytes().as_slice());
    } else if n == 0 {
        *log = (*log).push_back("zero".as_bytes().as_slice());
    } else {
        *log = (*log).push_back("neg".as_bytes().as_slice());
    }
}

#[test]
unconstrained fn test_conditional_statements() {
    let mut positive_log: [[u8]] = &[];
    let mut zero_log: [[u8]] = &[];
    let mut negative_log: [[u8]] = &[];

    record_sign(4, &mut positive_log);
    record_sign(0, &mut zero_log);
    record_sign(-9, &mut negative_log);

    assert_eq(positive_log[0], "pos".as_bytes().as_slice());
    assert_eq(zero_log[0], "zero".as_bytes().as_slice());
    assert_eq(negative_log[0], "neg".as_bytes().as_slice());
}
