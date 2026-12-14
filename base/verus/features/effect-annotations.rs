use vstd::prelude::*;

verus! {

#[derive(Debug, PartialEq, Eq)]
pub struct DivZeroError;

// Pure mathematical specification mode: statically forbids side effects and unwinding.
pub open spec fn add_exact(a: int, b: int) -> int {
    a + b
}

// Verified exec function annotated with `no_unwind` and `opens_invariants none`.
pub fn divide_safe(a: i64, b: i64) -> (result: Result<i64, DivZeroError>)
    requires
        !(a == i64::MIN && b == -1),
    ensures
        b == 0 ==> result == Err::<i64, DivZeroError>(DivZeroError),
        b != 0 ==> result == Ok::<i64, DivZeroError>(a / b),
    opens_invariants none
    no_unwind
{
    if b == 0 {
        Err(DivZeroError)
    } else {
        Ok(a / b)
    }
}

} // verus!

fn main() {
    assert_eq!(divide_safe(10, 2), Ok(5));
    assert_eq!(divide_safe(10, 0), Err(DivZeroError));
}
