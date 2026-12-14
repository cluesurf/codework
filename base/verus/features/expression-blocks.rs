use vstd::prelude::*;

verus! {

pub fn block_area() -> (area: i32)
    ensures
        area == 42,
{
    let area: i32 = {
        let width: i32 = 6;
        let height: i32 = 7;
        width * height
    };
    // Referencing `width` here is a compile error because its scope ended above.
    area
}

} // verus!

fn main() {
    assert_eq!(block_area(), 42);
}
