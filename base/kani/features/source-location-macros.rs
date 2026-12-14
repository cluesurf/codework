fn log_here() -> String {
    format!("{}:{}", file!(), line!())
}

#[kani::proof]
fn verify_source_location_macros() {
    let location = log_here();
    assert!(location.starts_with(file!()));
    assert!(location.ends_with(":2"));
}
