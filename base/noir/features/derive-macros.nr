#[derive(Eq)]
struct User {
    name: str<3>,
}

#[test]
fn test_derive_macros() {
    let first = User { name: "Ada" };
    let second = User { name: "Ada" };
    assert(first == second);
}
