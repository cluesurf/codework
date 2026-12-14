fn fail(message: &str) -> ! {
    panic!("{message}")
}

fn require_positive(number: i32) -> i32 {
    if number > 0 {
        number
    } else {
        fail("expected positive integer")
    }
}

#[kani::proof]
fn verify_require_positive() {
    assert_eq!(require_positive(8), 8);
}

#[kani::proof]
#[kani::should_panic]
fn verify_negative_diverges() {
    let _ = require_positive(-1);
}
