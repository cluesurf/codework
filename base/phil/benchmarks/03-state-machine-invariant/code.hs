{-# LANGUAGE DataKinds #-}
{-# LANGUAGE EmptyCase #-}
{-# LANGUAGE GADTs #-}
{-# LANGUAGE KindSignatures #-}
{-# LANGUAGE RankNTypes #-}
{-# LANGUAGE TypeOperators #-}

-- Phil assurance kernel verification witness for a two-process mutual exclusion state machine.
module Code
  ( ProcessPhase (..)
  , LockOwner (..)
  , MachineState (..)
  , InitialState
  , Not
  , Invariant (..)
  , MutualExclusion
  , Step (..)
  , Reachable (..)
  , invariantImpliesMutex
  , initialInvariant
  , stepPreservesInvariant
  , reachableInvariant
  , reachableMutualExclusion
  ) where

import Data.Type.Equality ((:~:) (Refl))
import Data.Void (Void)

data ProcessPhase
  = Idle
  | Waiting
  | Critical
  deriving (Eq, Show)

data LockOwner
  = Nobody
  | First
  | Second
  deriving (Eq, Show)

data MachineState = MkState ProcessPhase ProcessPhase LockOwner
  deriving (Eq, Show)

type InitialState = 'MkState 'Idle 'Idle 'Nobody

type Not p = p -> Void

data Invariant (s :: MachineState) where
  MkInvariant
    :: ((p1 :~: 'Critical) -> (owner :~: 'First))
    -> ((p2 :~: 'Critical) -> (owner :~: 'Second))
    -> Invariant ('MkState p1 p2 owner)

type MutualExclusion (p1 :: ProcessPhase) (p2 :: ProcessPhase) =
  Not (p1 :~: 'Critical, p2 :~: 'Critical)

data Step (s :: MachineState) (s' :: MachineState) where
  RequestOne :: Step ('MkState 'Idle p2 owner) ('MkState 'Waiting p2 owner)
  EnterOne   :: Step ('MkState 'Waiting p2 'Nobody) ('MkState 'Critical p2 'First)
  LeaveOne   :: Step ('MkState 'Critical p2 'First) ('MkState 'Idle p2 'Nobody)
  RequestTwo :: Step ('MkState p1 'Idle owner) ('MkState p1 'Waiting owner)
  EnterTwo   :: Step ('MkState p1 'Waiting 'Nobody) ('MkState p1 'Critical 'Second)
  LeaveTwo   :: Step ('MkState p1 'Critical 'Second) ('MkState p1 'Idle 'Nobody)

data Reachable (s :: MachineState) where
  ReachInit :: Reachable InitialState
  ReachStep :: Reachable s -> Step s s' -> Reachable s'

invariantImpliesMutex
  :: Invariant ('MkState p1 p2 owner)
  -> MutualExclusion p1 p2
invariantImpliesMutex (MkInvariant h1 h2) (p1Crit, p2Crit) =
  case (h1 p1Crit, h2 p2Crit) of
    (Refl, ownerEq) -> case ownerEq of {}

initialInvariant :: Invariant InitialState
initialInvariant =
  MkInvariant
    (\p -> case p of {})
    (\p -> case p of {})

stepPreservesInvariant
  :: Invariant s
  -> Step s s'
  -> Invariant s'
stepPreservesInvariant (MkInvariant h1 h2) step =
  case step of
    RequestOne ->
      MkInvariant (\p -> case p of {}) h2
    EnterOne ->
      MkInvariant
        (\Refl -> Refl)
        (\p2Crit -> case h2 p2Crit of {})
    LeaveOne ->
      MkInvariant
        (\p -> case p of {})
        (\p2Crit -> case h2 p2Crit of {})
    RequestTwo ->
      MkInvariant h1 (\p -> case p of {})
    EnterTwo ->
      MkInvariant
        (\p1Crit -> case h1 p1Crit of {})
        (\Refl -> Refl)
    LeaveTwo ->
      MkInvariant
        (\p1Crit -> case h1 p1Crit of {})
        (\p -> case p of {})

reachableInvariant :: Reachable s -> Invariant s
reachableInvariant ReachInit = initialInvariant
reachableInvariant (ReachStep prev step) =
  stepPreservesInvariant (reachableInvariant prev) step

reachableMutualExclusion
  :: Reachable ('MkState p1 p2 owner)
  -> MutualExclusion p1 p2
reachableMutualExclusion reach =
  invariantImpliesMutex (reachableInvariant reach)
