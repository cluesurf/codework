use vstd::prelude::*;

verus! {

pub fn longest<'a>(first: &'a str, second: &'a str) -> (result: &'a str)
    ensures
        first@.len() >= second@.len() ==> result@ == first@,
        first@.len() < second@.len() ==> result@ == second@,
{
    if first.len() >= second.len() {
        first
    } else {
        second
    }
}

} // verus!

fn main() {
    assert_eq!(longest("ada", "lovelace"), "lovelace");
}
