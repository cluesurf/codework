#[test]
fn test_boolean_values() {
    let is_ready: bool = true;
    let has_error: bool = false;

    assert(is_ready & !has_error);
    assert(!(!is_ready | has_error));
    assert(!(false | (3 > 5)));
    // if 1 {} // compile error: expected bool, found integer
}
