use vstd::prelude::*;

verus! {

pub fn record_ping() -> (done: ())
    ensures
        done == (),
{
}

pub fn verify_unit() -> (is_unit: bool)
    ensures
        is_unit,
{
    let done: () = record_ping();
    done == ()
}

} // verus!

fn main() {
    assert!(verify_unit());
}
