fn parse_pair(input: Option<i32>) -> i32 {
    let Some(value) = input else {
        return 0;
    };
    value * 2
}

#[kani::proof]
fn verify_let_else() {
    assert_eq!(parse_pair(Some(21)), 42);
    assert_eq!(parse_pair(None), 0);

    let number: i16 = kani::any();
    assert_eq!(parse_pair(Some(number as i32)), (number as i32) * 2);
}
