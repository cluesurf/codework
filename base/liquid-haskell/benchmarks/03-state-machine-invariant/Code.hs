{-@ LIQUID "--reflection" @-}
{-@ LIQUID "--ple" @-}

module Code where

data ProcessPhase = Idle | Waiting | Critical
  deriving (Eq, Show)

data LockOwner = Nobody | First | Second
  deriving (Eq, Show)

data ProtocolState = ProtocolState
  { processOne :: ProcessPhase
  , processTwo :: ProcessPhase
  , lockOwner :: LockOwner
  }
  deriving (Eq, Show)

data Action
  = RequestOne
  | EnterOne
  | LeaveOne
  | RequestTwo
  | EnterTwo
  | LeaveTwo
  deriving (Eq, Show)

data ActionList = End | Act Action ActionList
  deriving (Eq, Show)

{-@ reflect initialState @-}
initialState :: ProtocolState
initialState = ProtocolState Idle Idle Nobody

{-@ reflect safetyInvariant @-}
safetyInvariant :: ProtocolState -> Bool
safetyInvariant (ProtocolState p1 p2 owner) =
  (p1 /= Critical || owner == First) &&
  (p2 /= Critical || owner == Second)

{-@ reflect mutualExclusion @-}
mutualExclusion :: ProtocolState -> Bool
mutualExclusion (ProtocolState p1 p2 _) =
  not (p1 == Critical && p2 == Critical)

{-@ reflect stepAction @-}
stepAction :: ProtocolState -> Action -> ProtocolState
stepAction s@(ProtocolState p1 p2 owner) action =
  case action of
    RequestOne -> if p1 == Idle then ProtocolState Waiting p2 owner else s
    EnterOne -> if p1 == Waiting && owner == Nobody then ProtocolState Critical p2 First else s
    LeaveOne -> if p1 == Critical && owner == First then ProtocolState Idle p2 Nobody else s
    RequestTwo -> if p2 == Idle then ProtocolState p1 Waiting owner else s
    EnterTwo -> if p2 == Waiting && owner == Nobody then ProtocolState p1 Critical Second else s
    LeaveTwo -> if p2 == Critical && owner == Second then ProtocolState p1 Idle Nobody else s

{-@ reflect runTrace @-}
runTrace :: ProtocolState -> ActionList -> ProtocolState
runTrace s End = s
runTrace s (Act action rest) = runTrace (stepAction s action) rest

{-@ invariantImpliesMutex :: s:{ v:ProtocolState | safetyInvariant v } -> { mutualExclusion s } @-}
invariantImpliesMutex :: ProtocolState -> ()
invariantImpliesMutex _ = ()

{-@ initialInvariant :: { safetyInvariant initialState } @-}
initialInvariant :: ()
initialInvariant = ()

{-@ stepPreservesInvariant
      :: s:{ v:ProtocolState | safetyInvariant v }
      -> a:Action
      -> { safetyInvariant (stepAction s a) } @-}
stepPreservesInvariant :: ProtocolState -> Action -> ()
stepPreservesInvariant _ _ = ()

{-@ tracePreservesInvariant
      :: s:{ v:ProtocolState | safetyInvariant v }
      -> actions:ActionList
      -> { safetyInvariant (runTrace s actions) } @-}
tracePreservesInvariant :: ProtocolState -> ActionList -> ()
tracePreservesInvariant _ End = ()
tracePreservesInvariant s (Act action rest) =
  case stepPreservesInvariant s action of
    () -> tracePreservesInvariant (stepAction s action) rest

{-@ reachableMutualExclusion :: actions:ActionList -> { mutualExclusion (runTrace initialState actions) } @-}
reachableMutualExclusion :: ActionList -> ()
reachableMutualExclusion actions =
  case tracePreservesInvariant initialState actions of
    () -> invariantImpliesMutex (runTrace initialState actions)
