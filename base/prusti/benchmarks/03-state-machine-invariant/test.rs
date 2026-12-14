mod code;

use code::*;
use prusti_contracts::*;

fn verify_state_machine_invariant() {
    let trace = [
        Action::RequestOne,
        Action::EnterOne,
        Action::RequestTwo,
        Action::LeaveOne,
        Action::EnterTwo,
    ];

    let final_state = run_trace(&trace);
    prusti_assert!(safety_invariant(&final_state));
    prusti_assert!(mutual_exclusion(&final_state));
}

fn main() {
    verify_state_machine_invariant();
}
