use vstd::prelude::*;

verus! {

pub fn read_twice() -> (total: i32)
    ensures
        total == 20,
{
    let score: i32 = 10;
    let ref_a: &i32 = &score;
    let ref_b: &i32 = &score;
    // Assigning `score = 20;` while `ref_a` is live fails compilation (E0506).
    *ref_a + *ref_b
}

} // verus!

fn main() {
    assert_eq!(read_twice(), 20);
}
