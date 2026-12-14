mod code;

use code::*;

fn decode_phase(tag: u8) -> ProcessPhase {
    match tag % 3 {
        0 => ProcessPhase::Idle,
        1 => ProcessPhase::Waiting,
        _ => ProcessPhase::Critical,
    }
}

fn decode_owner(tag: u8) -> LockOwner {
    match tag % 3 {
        0 => LockOwner::Nobody,
        1 => LockOwner::First,
        _ => LockOwner::Second,
    }
}

fn decode_action(tag: u8) -> Action {
    match tag % 6 {
        0 => Action::RequestOne,
        1 => Action::EnterOne,
        2 => Action::LeaveOne,
        3 => Action::RequestTwo,
        4 => Action::EnterTwo,
        _ => Action::LeaveTwo,
    }
}

#[kani::proof]
fn verify_inductive_step() {
    let state = ProtocolState {
        process_one: decode_phase(kani::any()),
        process_two: decode_phase(kani::any()),
        lock_owner: decode_owner(kani::any()),
    };
    kani::assume(safety_invariant(&state));

    let action = decode_action(kani::any());
    let next = step_action(state, action);

    assert!(safety_invariant(&next));
    assert!(mutual_exclusion(&next));
}

#[kani::proof]
#[kani::unwind(10)]
fn verify_bounded_trace() {
    let mut state = initial_state();
    assert!(safety_invariant(&state));
    assert!(mutual_exclusion(&state));

    let mut step_index = 0;
    while step_index < 8 {
        let action = decode_action(kani::any());
        state = step_action(state, action);
        assert!(safety_invariant(&state));
        assert!(mutual_exclusion(&state));
        step_index += 1;
    }
}

fn main() {}
