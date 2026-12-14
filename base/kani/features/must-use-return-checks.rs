#[must_use = "inspect the Result from save_record"]
fn save_record(identifier: u32) -> Result<bool, &'static str> {
    if identifier > 0 {
        Ok(true)
    } else {
        Err("invalid id")
    }
}

// A bare statement `save_record(1);` emits an `unused_must_use` diagnostic.
#[kani::proof]
fn verify_must_use() {
    let status = save_record(1);
    assert_eq!(status, Ok(true));
    assert_eq!(save_record(0), Err("invalid id"));
}
