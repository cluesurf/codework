#[must_use]
fn save_record(id: u32) -> Result<bool, ByteArray> {
    if id > 0 {
        Result::Ok(true)
    } else {
        Result::Err("invalid id")
    }
}

fn main() {
    // Calling `save_record(1);` without consuming the return value emits a warning.
    let status = save_record(1);
    assert_eq!(status, Result::Ok(true));
}
