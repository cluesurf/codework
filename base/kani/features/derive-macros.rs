#[derive(Debug, PartialEq, Eq)]
struct User {
    name: &'static str,
}

#[kani::proof]
fn verify_derive_macros() {
    let first = User { name: "Ada" };
    let second = User { name: "Ada" };
    assert_eq!(first, second);
    assert_eq!(format!("{first:?}"), "User { name: \"Ada\" }");
}
