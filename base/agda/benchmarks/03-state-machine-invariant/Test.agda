module Test where

open import Code

state-one : State
state-one = mkState Waiting Idle Nobody

state-two : State
state-two = mkState Critical Idle First

state-three : State
state-three = mkState Idle Idle Nobody

state-four : State
state-four = mkState Idle Waiting Nobody

state-five : State
state-five = mkState Idle Critical Second

trace-reachable : Reachable state-five
trace-reachable =
  reachStep
    (reachStep
      (reachStep
        (reachStep
          (reachStep reachInit requestOne)
          enterOne)
        leaveOne)
      requestTwo)
    enterTwo

check-trace-mutex : MutualExclusion state-five
check-trace-mutex = reachable-mutex trace-reachable

check-init-mutex : MutualExclusion initialState
check-init-mutex = reachable-mutex reachInit
