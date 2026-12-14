macro_rules! unless {
    ($condition:expr, $body:expr) => {
        if !($condition) {
            $body;
        }
    };
}

#[kani::proof]
fn verify_pattern_macros() {
    let mut total = 0;
    unless!(false, total = 99);
    assert_eq!(total, 99);

    unless!(true, total = 0);
    assert_eq!(total, 99);
}
