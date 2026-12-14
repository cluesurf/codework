use vstd::prelude::*;

verus! {

#[derive(Debug, PartialEq, Eq)]
pub struct User {
    pub name: &'static str,
}

pub fn make_user(name: &'static str) -> (user: User)
    ensures
        user.name == name,
{
    User { name }
}

} // verus!

fn main() {
    let first = make_user("Ada");
    let second = make_user("Ada");
    assert_eq!(first, second);
    assert_eq!(format!("{first:?}"), "User { name: \"Ada\" }");
}
