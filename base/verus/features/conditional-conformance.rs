use vstd::prelude::*;

verus! {

pub struct Wrap<T>(pub T);

pub struct Opaque;

pub trait Equatable {
    spec fn eq_spec(&self, other: &Self) -> bool;

    fn equals(&self, other: &Self) -> (same: bool)
        ensures
            same == self.eq_spec(other);
}

impl Equatable for i32 {
    open spec fn eq_spec(&self, other: &i32) -> bool {
        *self == *other
    }

    fn equals(&self, other: &i32) -> (same: bool) {
        *self == *other
    }
}

impl<T: Equatable> Equatable for Wrap<T> {
    open spec fn eq_spec(&self, other: &Wrap<T>) -> bool {
        self.0.eq_spec(&other.0)
    }

    fn equals(&self, other: &Wrap<T>) -> (same: bool) {
        self.0.equals(&other.0)
    }
}

} // verus!

fn main() {
    assert!(Wrap(5).equals(&Wrap(5)));
    assert!(!Wrap(5).equals(&Wrap(6)));
    // `Wrap(Opaque).equals(&Wrap(Opaque))` fails compilation because `Opaque` is not `Equatable`.
    let _opaque = Wrap(Opaque);
}
