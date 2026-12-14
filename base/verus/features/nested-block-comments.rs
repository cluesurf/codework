use vstd::prelude::*;

verus! {

pub fn active_value() -> (result: i32)
    ensures
        result == 42,
{
    /* Outer comment wrapping disabled logic:
       /* Inner nested comment around an older return value:
          return 13;
       */
       let stale = 99;
    */
    42
}

} // verus!

fn main() {
    assert_eq!(active_value(), 42);
}
