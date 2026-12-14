// Record line and branch coverage:
// RUSTFLAGS="-C instrument-coverage" cargo test
fn classify(n: i32) -> &'static str {
    if n >= 0 {
        "positive"
    } else {
        "negative"
    }
}

#[test]
fn covers_positive_branch() {
    assert_eq!(classify(5), "positive");
}

fn main() {
    println!("{}", classify(5));
}
