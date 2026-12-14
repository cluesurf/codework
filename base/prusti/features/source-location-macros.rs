fn log_here() -> String {
    format!("{}:{}", file!(), line!())
}

fn main() {
    let location = log_here();
    assert!(location.contains(":2"));
}
