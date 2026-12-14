// Two-process mutual exclusion state machine and safety invariant (03-state-machine-invariant)

spec "state-machine-invariant" {
  version "0.1.0"
}

use "@specforge/software"
use "@specforge/governance"
use "@specforge/formal"

type process_phase "Process lifecycle state: Idle, Waiting, or Critical" {
  status verified
}

type lock_owner "Exclusive lock holder: Nobody, First, or Second" {
  status verified
}

type protocol_state "Combined state (process_one, process_two, lock_owner)" {
  status verified
}

type protocol_action "Transition event: RequestOne, EnterOne, LeaveOne, RequestTwo, EnterTwo, LeaveTwo" {
  status verified
}

behavior initial_state "Construct initial protocol state with both processes Idle and lock Nobody" {
  status   verified
  contract "Returns protocol_state(Idle, Idle, Nobody)"
  types    [protocol_state]

  verify unit "initial state satisfies lock ownership invariant"
}

behavior step_action "Apply one deterministic protocol transition preserving lock ownership" {
  status   verified
  contract "EnterOne requires process_one == Waiting && lock_owner == Nobody; EnterTwo requires process_two == Waiting && lock_owner == Nobody"
  types    [protocol_state, protocol_action, process_phase, lock_owner]

  verify unit "RequestOne transitions Idle to Waiting"
  verify unit "EnterOne acquires lock when Nobody holds it"
  verify unit "EnterTwo is rejected while First holds lock"
  verify unit "LeaveOne releases lock back to Nobody"
}

invariant lock_ownership_inductive "Critical section membership implies exclusive lock ownership" {
  status   verified
  enforced [initial_state, step_action]
  rule     "forall s: protocol_state. (s.process_one == Critical => s.lock_owner == First) && (s.process_two == Critical => s.lock_owner == Second)"

  verify formal "base case on initial_state and inductive preservation across all 6 actions"
}

invariant mutual_exclusion_safety "At most one process can occupy the critical section in any reachable state" {
  status   verified
  enforced [initial_state, step_action]
  depends  [lock_ownership_inductive]
  rule     "forall s: protocol_state. !(s.process_one == Critical && s.process_two == Critical)"

  verify formal "direct consequence of lock_ownership_inductive since First != Second"
}
