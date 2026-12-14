#[derive(Debug, PartialEq, Eq)]
struct User(&'static str);

fn main() {
    let first = User("Ada");
    let second = User("Ada");
    assert_eq!(first, second);
    assert_eq!(format!("{first:?}"), "User(\"Ada\")");
}
