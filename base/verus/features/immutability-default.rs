use vstd::prelude::*;

verus! {

pub fn binding_demo() -> (result: (i32, i32, i32))
    ensures
        result == (10, 15, 2),
{
    let base: i32 = 10;
    let next: i32 = base + 5;
    let mut count: i32 = 0;
    count = count + 1;
    count = count + 1;
    (base, next, count)
}

} // verus!

fn main() {
    assert_eq!(binding_demo(), (10, 15, 2));
}
