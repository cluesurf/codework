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

pub fn initial_state() -> ProtocolState {
    ProtocolState {
        process_one: ProcessPhase::Idle,
        process_two: ProcessPhase::Idle,
        lock_owner: LockOwner::Nobody,
    }
}

pub fn safety_invariant(state: &ProtocolState) -> bool {
    (state.process_one != ProcessPhase::Critical || state.lock_owner == LockOwner::First) &&
    (state.process_two != ProcessPhase::Critical || state.lock_owner == LockOwner::Second)
}

pub fn mutual_exclusion(state: &ProtocolState) -> bool {
    !(state.process_one == ProcessPhase::Critical && state.process_two == ProcessPhase::Critical)
}

pub fn step_action(state: ProtocolState, action: Action) -> ProtocolState {
    match action {
        Action::RequestOne => {
            if state.process_one == ProcessPhase::Idle {
                ProtocolState { process_one: ProcessPhase::Waiting, ..state }
            } else {
                state
            }
        }
        Action::EnterOne => {
            if state.process_one == ProcessPhase::Waiting && state.lock_owner == LockOwner::Nobody {
                ProtocolState {
                    process_one: ProcessPhase::Critical,
                    lock_owner: LockOwner::First,
                    ..state
                }
            } else {
                state
            }
        }
        Action::LeaveOne => {
            if state.process_one == ProcessPhase::Critical && state.lock_owner == LockOwner::First {
                ProtocolState {
                    process_one: ProcessPhase::Idle,
                    lock_owner: LockOwner::Nobody,
                    ..state
                }
            } else {
                state
            }
        }
        Action::RequestTwo => {
            if state.process_two == ProcessPhase::Idle {
                ProtocolState { process_two: ProcessPhase::Waiting, ..state }
            } else {
                state
            }
        }
        Action::EnterTwo => {
            if state.process_two == ProcessPhase::Waiting && state.lock_owner == LockOwner::Nobody {
                ProtocolState {
                    process_two: ProcessPhase::Critical,
                    lock_owner: LockOwner::Second,
                    ..state
                }
            } else {
                state
            }
        }
        Action::LeaveTwo => {
            if state.process_two == ProcessPhase::Critical && state.lock_owner == LockOwner::Second {
                ProtocolState {
                    process_two: ProcessPhase::Idle,
                    lock_owner: LockOwner::Nobody,
                    ..state
                }
            } else {
                state
            }
        }
    }
}
