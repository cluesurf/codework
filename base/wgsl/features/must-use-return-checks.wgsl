@must_use
fn saveRecord(id: u32) -> bool {
    return id > 0u;
}

fn commitRecord() -> bool {
    // saveRecord(1u); // Compile error: @must_use return value ignored
    let saved = saveRecord(1u);
    return saved;
}
