#[derive(Clone, Copy, PartialEq, Eq, Debug)]
struct Profile {
    name: &'static str,
    role: &'static str,
    active: bool,
}

fn main() {
    let original = Profile { name: "Ada", role: "member", active: true };
    let promoted = Profile { role: "admin", ..original };
    assert_eq!(promoted.role, "admin");
    assert_eq!(promoted.name, "Ada");
    assert!(promoted.active);
    assert_eq!(original.role, "member");
}
