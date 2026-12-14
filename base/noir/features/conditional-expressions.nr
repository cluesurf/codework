fn classify(temperature: i32) -> [u8] {
    let tier = if temperature >= 30 {
        "hot".as_bytes().as_slice()
    } else if temperature >= 15 {
        "mild".as_bytes().as_slice()
    } else {
        "cold".as_bytes().as_slice()
    };
    tier
}

#[test]
fn test_conditional_expressions() {
    assert_eq(classify(32), "hot".as_bytes().as_slice());
    assert_eq(classify(20), "mild".as_bytes().as_slice());
    assert_eq(classify(5), "cold".as_bytes().as_slice());
}
