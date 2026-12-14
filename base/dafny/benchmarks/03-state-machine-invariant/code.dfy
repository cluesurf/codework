datatype ProcessPhase = Idle | Waiting | Critical
datatype LockOwner = Nobody | First | Second

datatype ProtocolState = ProtocolState(
  processOne: ProcessPhase,
  processTwo: ProcessPhase,
  lockOwner: LockOwner
)

datatype Action =
  | RequestOne
  | EnterOne
  | LeaveOne
  | RequestTwo
  | EnterTwo
  | LeaveTwo

function InitialState(): ProtocolState
{
  ProtocolState(Idle, Idle, Nobody)
}

predicate SafetyInvariant(s: ProtocolState)
{
  (s.processOne == Critical ==> s.lockOwner == First) &&
  (s.processTwo == Critical ==> s.lockOwner == Second)
}

predicate MutualExclusion(s: ProtocolState)
{
  !(s.processOne == Critical && s.processTwo == Critical)
}

function StepAction(s: ProtocolState, action: Action): ProtocolState
{
  match action
  case RequestOne =>
    if s.processOne == Idle then s.(processOne := Waiting) else s
  case EnterOne =>
    if s.processOne == Waiting && s.lockOwner == Nobody
    then s.(processOne := Critical, lockOwner := First)
    else s
  case LeaveOne =>
    if s.processOne == Critical && s.lockOwner == First
    then s.(processOne := Idle, lockOwner := Nobody)
    else s
  case RequestTwo =>
    if s.processTwo == Idle then s.(processTwo := Waiting) else s
  case EnterTwo =>
    if s.processTwo == Waiting && s.lockOwner == Nobody
    then s.(processTwo := Critical, lockOwner := Second)
    else s
  case LeaveTwo =>
    if s.processTwo == Critical && s.lockOwner == Second
    then s.(processTwo := Idle, lockOwner := Nobody)
    else s
}

function RunTrace(s: ProtocolState, actions: seq<Action>): ProtocolState
  decreases |actions|
{
  if |actions| == 0 then
    s
  else
    RunTrace(StepAction(s, actions[0]), actions[1..])
}

lemma InvariantImpliesMutex(s: ProtocolState)
  requires SafetyInvariant(s)
  ensures MutualExclusion(s)
{
}

lemma InitialInvariant()
  ensures SafetyInvariant(InitialState())
{
}

lemma StepPreservesInvariant(s: ProtocolState, action: Action)
  requires SafetyInvariant(s)
  ensures SafetyInvariant(StepAction(s, action))
{
}

lemma TracePreservesInvariant(s: ProtocolState, actions: seq<Action>)
  requires SafetyInvariant(s)
  ensures SafetyInvariant(RunTrace(s, actions))
  decreases |actions|
{
  if |actions| > 0 {
    StepPreservesInvariant(s, actions[0]);
    TracePreservesInvariant(StepAction(s, actions[0]), actions[1..]);
  }
}

lemma ReachableMutualExclusion(actions: seq<Action>)
  ensures MutualExclusion(RunTrace(InitialState(), actions))
{
  InitialInvariant();
  TracePreservesInvariant(InitialState(), actions);
  InvariantImpliesMutex(RunTrace(InitialState(), actions));
}
