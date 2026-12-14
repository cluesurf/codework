#[derive(Clone, Copy, PartialEq, Eq)]
struct Profile {
    name: &'static str,
    role: &'static str,
    active: bool,
}

#[kani::proof]
fn verify_record_update() {
    let original = Profile {
        name: "Ada",
        role: "member",
        active: true,
    };
    let promoted = Profile {
        role: "admin",
        ..original
    };

    assert_eq!(promoted.name, "Ada");
    assert_eq!(promoted.role, "admin");
    assert!(promoted.active);
    assert_eq!(original.role, "member");
}
