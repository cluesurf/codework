#[derive(Drop, Debug, PartialEq)]
struct User {
    name: ByteArray,
}

fn main() {
    let first = User { name: "Ada" };
    let second = User { name: "Ada" };

    assert_eq!(first == second, true);
    assert_eq!(format!("{first:?}"), "User { name: \"Ada\" }");
}
