use vstd::prelude::*;

verus! {

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Profile {
    pub name: &'static str,
    pub role: &'static str,
    pub active: bool,
}

pub fn promote(original: Profile) -> (promoted: Profile)
    ensures
        promoted.name == original.name,
        promoted.role == "admin",
        promoted.active == original.active,
{
    Profile { role: "admin", ..original }
}

} // verus!

fn main() {
    let original = Profile { name: "Ada", role: "member", active: true };
    let promoted = promote(original);
    assert_eq!(promoted, Profile { name: "Ada", role: "admin", active: true });
    assert_eq!(original.role, "member");
}
