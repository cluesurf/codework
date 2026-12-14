use vstd::prelude::*;

verus! {

// Verus models refinement types `{ x: i64 | x != 0 }` with a private-field struct
// carrying a `#[verifier::type_invariant]` predicate checked at construction.
pub struct NonZero {
    value: i64,
}

impl NonZero {
    #[verifier::type_invariant]
    spec fn wf(self) -> bool {
        self.value != 0
    }

    pub closed spec fn view(self) -> int {
        self.value as int
    }

    pub fn new(value: i64) -> (nz: Self)
        requires
            value != 0,
        ensures
            nz.view() == value as int,
    {
        NonZero { value }
    }

    pub fn divide(numerator: i64, divisor: NonZero) -> (quotient: i64)
        requires
            !(numerator == i64::MIN && divisor.view() == -1),
        ensures
            quotient == numerator / divisor.view(),
    {
        proof {
            use_type_invariant(&divisor);
        }
        numerator / divisor.value
    }
}

} // verus!

fn main() {
    let d = NonZero::new(4);
    assert_eq!(NonZero::divide(20, d), 5);
}
