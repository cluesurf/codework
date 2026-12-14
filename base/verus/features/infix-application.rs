use vstd::prelude::*;

verus! {

pub open spec fn spec_divides(a: int, b: int) -> bool {
    a != 0 && b % a == 0
}

pub fn divides(a: i64, b: i64) -> (result: bool)
    requires
        a != 0,
        !(b == i64::MIN && a == -1),
    ensures
        result == spec_divides(a as int, b as int),
{
    b % a == 0
}

pub trait Divides {
    fn divides_into(self, target: i64) -> (result: bool)
        requires
            self != 0,
            !(target == i64::MIN && self == -1),
        ensures
            result == spec_divides(self as int, target as int);
}

impl Divides for i64 {
    fn divides_into(self, target: i64) -> (result: bool) {
        divides(self, target)
    }
}

} // verus!

fn main() {
    assert!(3i64.divides_into(12));
    assert!(!5i64.divides_into(12));
}
