#[must_use = "save status must be checked"]
fn save_record(id: u32) -> Result<bool, &'static str> {
    if id > 0 { Ok(true) } else { Err("invalid id") }
}

fn main() {
    // A bare `save_record(1);` emits an `unused_must_use` compiler warning.
    let status = save_record(1);
    println!("{status:?}");
}
