{-# LANGUAGE DataKinds #-}

module Main (main) where

import Code
  ( LockOwner (..)
  , MachineState (..)
  , MutualExclusion
  , ProcessPhase (..)
  , Reachable (..)
  , Step (..)
  , reachableMutualExclusion
  )

traceOne :: Reachable ('MkState 'Critical 'Waiting 'First)
traceOne =
  ReachStep
    (ReachStep
      (ReachStep ReachInit RequestOne)
      EnterOne)
    RequestTwo

traceHandoff :: Reachable ('MkState 'Idle 'Critical 'Second)
traceHandoff =
  ReachStep
    (ReachStep traceOne LeaveOne)
    EnterTwo

verifyMutexOne :: MutualExclusion 'Critical 'Waiting
verifyMutexOne = reachableMutualExclusion traceOne

verifyMutexHandoff :: MutualExclusion 'Idle 'Critical
verifyMutexHandoff = reachableMutualExclusion traceHandoff

main :: IO ()
main = do
  let _ = verifyMutexOne
      _ = verifyMutexHandoff
  putStrLn "state_machine_invariant verified"
