use vstd::prelude::*;

mod math_internal {
    use vstd::prelude::*;

    verus! {

    pub fn clamp(x: i32, lo: i32, hi: i32) -> (result: i32)
        requires
            lo <= hi,
        ensures
            lo <= result <= hi,
    {
        if x < lo { lo } else if x > hi { hi } else { x }
    }

    } // verus!
}

pub mod prelude {
    pub use super::math_internal::clamp;
}

use prelude::clamp;

fn main() {
    assert_eq!(clamp(15, 0, 10), 10);
    assert_eq!(clamp(-2, 0, 10), 0);
}
