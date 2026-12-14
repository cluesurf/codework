type ProcessPhase:
  case Idle:
  case Waiting:
  case Critical:

type LockOwner:
  case Nobody:
  case First:
  case Second:

type ProtocolState:
  case State:
    process_one: ProcessPhase
    process_two: ProcessPhase
    lock_owner: LockOwner

type Action:
  case RequestOne:
  case EnterOne:
  case LeaveOne:
  case RequestTwo:
  case EnterTwo:
  case LeaveTwo:

type ActionList:
  case End:
  case Act:
    action: Action
    rest: ActionList

def bool_and(a: Bool, b: Bool) -> Bool:
  match a:
    case True{}:
      b
    case False{}:
      False{}

def initial_state() -> ProtocolState:
  State{Idle{}, Idle{}, Nobody{}}

def safety_invariant(s: ProtocolState) -> Bool:
  match s:
    case State{p1, p2, owner}:
      one_ok = match p1 owner:
        case Critical{} First{}:
          True{}
        case Critical{} _:
          False{}
        case _ _:
          True{}
      two_ok = match p2 owner:
        case Critical{} Second{}:
          True{}
        case Critical{} _:
          False{}
        case _ _:
          True{}
      bool_and(one_ok, two_ok)

def mutual_exclusion(s: ProtocolState) -> Bool:
  match s:
    case State{p1, p2, _}:
      match p1 p2:
        case Critical{} Critical{}:
          False{}
        case _ _:
          True{}

def step_action(s: ProtocolState, action: Action) -> ProtocolState:
  match s:
    case State{p1, p2, owner}:
      match action:
        case RequestOne{}:
          match p1:
            case Idle{}:
              State{Waiting{}, p2, owner}
            case _:
              State{p1, p2, owner}
        case EnterOne{}:
          match p1 owner:
            case Waiting{} Nobody{}:
              State{Critical{}, p2, First{}}
            case _ _:
              State{p1, p2, owner}
        case LeaveOne{}:
          match p1 owner:
            case Critical{} First{}:
              State{Idle{}, p2, Nobody{}}
            case _ _:
              State{p1, p2, owner}
        case RequestTwo{}:
          match p2:
            case Idle{}:
              State{p1, Waiting{}, owner}
            case _:
              State{p1, p2, owner}
        case EnterTwo{}:
          match p2 owner:
            case Waiting{} Nobody{}:
              State{p1, Critical{}, Second{}}
            case _ _:
              State{p1, p2, owner}
        case LeaveTwo{}:
          match p2 owner:
            case Critical{} Second{}:
              State{p1, Idle{}, Nobody{}}
            case _ _:
              State{p1, p2, owner}

def run_trace(s: ProtocolState, actions: ActionList) -> ProtocolState:
  match actions:
    case End{}:
      s
    case Act{action, rest}:
      run_trace(step_action(s, action), rest)

def invariant_implies_mutex(s: ProtocolState, h: Bool{safety_invariant(s) == True{}}) -> Bool{mutual_exclusion(s) == True{}}:
  match s:
    case State{p1, p2, owner}:
      match p1 p2 owner:
        case Critical{} Critical{} Nobody{}:
          absurd(h)
        case Critical{} Critical{} First{}:
          absurd(h)
        case Critical{} Critical{} Second{}:
          absurd(h)
        case _ _ _:
          finally

def initial_invariant() -> Bool{safety_invariant(initial_state()) == True{}}:
  finally

def step_preserves_invariant(s: ProtocolState, action: Action, h: Bool{safety_invariant(s) == True{}}) -> Bool{safety_invariant(step_action(s, action)) == True{}}:
  match s action:
    case State{p1, p2, owner} a:
      match a p1 p2 owner:
        case EnterOne{} Waiting{} Critical{} Nobody{}:
          absurd(h)
        case LeaveOne{} Critical{} Critical{} First{}:
          absurd(h)
        case EnterTwo{} Critical{} Waiting{} Nobody{}:
          absurd(h)
        case LeaveTwo{} Critical{} Critical{} Second{}:
          absurd(h)
        case _ _ _ _:
          h

def trace_preserves_invariant(s: ProtocolState, actions: ActionList, h: Bool{safety_invariant(s) == True{}}) -> Bool{safety_invariant(run_trace(s, actions)) == True{}}:
  match actions:
    case End{}:
      h
    case Act{action, rest}:
      trace_preserves_invariant(step_action(s, action), rest, step_preserves_invariant(s, action, h))

def reachable_mutual_exclusion(actions: ActionList) -> Bool{mutual_exclusion(run_trace(initial_state(), actions)) == True{}}:
  invariant_implies_mutex(
    run_trace(initial_state(), actions),
    trace_preserves_invariant(initial_state(), actions, initial_invariant())
  )
