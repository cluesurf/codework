#[must_use = "save status must be inspected"]
fn save_record(id: u32) -> Result<bool, &'static str> {
    if id > 0 { Ok(true) } else { Err("invalid id") }
}

fn main() {
    // Calling `save_record(1);` without binding emits an `unused_must_use` diagnostic.
    let status = save_record(1);
    assert_eq!(status, Ok(true));
}
