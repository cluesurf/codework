use vstd::prelude::*;

verus! {

#[derive(PartialEq, Eq, Clone, Copy)]
pub enum ProcessPhase {
    Idle,
    Waiting,
    Critical,
}

#[derive(PartialEq, Eq, Clone, Copy)]
pub enum LockOwner {
    Nobody,
    First,
    Second,
}

#[derive(PartialEq, Eq, Clone, Copy)]
pub struct ProtocolState {
    pub process_one: ProcessPhase,
    pub process_two: ProcessPhase,
    pub lock_owner: LockOwner,
}

#[derive(PartialEq, Eq, Clone, Copy)]
pub enum Action {
    RequestOne,
    EnterOne,
    LeaveOne,
    RequestTwo,
    EnterTwo,
    LeaveTwo,
}

pub open spec fn safety_invariant(s: ProtocolState) -> bool {
    (s.process_one == ProcessPhase::Critical ==> s.lock_owner == LockOwner::First) &&
    (s.process_two == ProcessPhase::Critical ==> s.lock_owner == LockOwner::Second)
}

pub open spec fn mutual_exclusion(s: ProtocolState) -> bool {
    !(s.process_one == ProcessPhase::Critical && s.process_two == ProcessPhase::Critical)
}

pub fn initial_state() -> (state: ProtocolState)
    ensures
        safety_invariant(state),
        mutual_exclusion(state),
{
    ProtocolState {
        process_one: ProcessPhase::Idle,
        process_two: ProcessPhase::Idle,
        lock_owner: LockOwner::Nobody,
    }
}

pub fn step_action(s: ProtocolState, action: Action) -> (next: ProtocolState)
    requires
        safety_invariant(s),
    ensures
        safety_invariant(next),
        mutual_exclusion(next),
{
    match action {
        Action::RequestOne => {
            if s.process_one == ProcessPhase::Idle {
                ProtocolState { process_one: ProcessPhase::Waiting, ..s }
            } else {
                s
            }
        },
        Action::EnterOne => {
            if s.process_one == ProcessPhase::Waiting && s.lock_owner == LockOwner::Nobody {
                ProtocolState {
                    process_one: ProcessPhase::Critical,
                    lock_owner: LockOwner::First,
                    ..s
                }
            } else {
                s
            }
        },
        Action::LeaveOne => {
            if s.process_one == ProcessPhase::Critical && s.lock_owner == LockOwner::First {
                ProtocolState {
                    process_one: ProcessPhase::Idle,
                    lock_owner: LockOwner::Nobody,
                    ..s
                }
            } else {
                s
            }
        },
        Action::RequestTwo => {
            if s.process_two == ProcessPhase::Idle {
                ProtocolState { process_two: ProcessPhase::Waiting, ..s }
            } else {
                s
            }
        },
        Action::EnterTwo => {
            if s.process_two == ProcessPhase::Waiting && s.lock_owner == LockOwner::Nobody {
                ProtocolState {
                    process_two: ProcessPhase::Critical,
                    lock_owner: LockOwner::Second,
                    ..s
                }
            } else {
                s
            }
        },
        Action::LeaveTwo => {
            if s.process_two == ProcessPhase::Critical && s.lock_owner == LockOwner::Second {
                ProtocolState {
                    process_two: ProcessPhase::Idle,
                    lock_owner: LockOwner::Nobody,
                    ..s
                }
            } else {
                s
            }
        },
    }
}

pub fn run_trace(actions: &[Action]) -> (final_state: ProtocolState)
    ensures
        safety_invariant(final_state),
        mutual_exclusion(final_state),
{
    let mut state = initial_state();
    let mut index: usize = 0;

    while index < actions.len()
        invariant
            0 <= index <= actions.len(),
            safety_invariant(state),
            mutual_exclusion(state),
        decreases actions.len() - index,
    {
        state = step_action(state, actions[index]);
        index = index + 1;
    }

    state
}

} // verus!
