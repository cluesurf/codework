mod code;

use code::*;
use vstd::prelude::*;

verus! {

fn main() {
    let trace = [
        Action::RequestOne,
        Action::EnterOne,
        Action::RequestTwo,
        Action::LeaveOne,
        Action::EnterTwo,
    ];

    let final_state = run_trace(&trace);
    assert(safety_invariant(final_state));
    assert(mutual_exclusion(final_state));
}

} // verus!
