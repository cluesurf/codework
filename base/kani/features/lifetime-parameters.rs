fn longest<'a>(first: &'a str, second: &'a str) -> &'a str {
    if first.len() >= second.len() {
        first
    } else {
        second
    }
}

#[kani::proof]
fn verify_lifetime_parameters() {
    let result = longest("ada", "lovelace");
    assert_eq!(result, "lovelace");
}
