# Phase encoding: 0 = Idle, 1 = Waiting, 2 = Critical
# Owner encoding: 0 = Nobody, 1 = First, 2 = Second

type ProtocolState:
  State { p1, p2, owner }

def initial_state():
  return ProtocolState/State { p1: 0, p2: 0, owner: 0 }

def safety_invariant(state):
  match state:
    case ProtocolState/State:
      one_ok = (state.p1 != 2) | (state.owner == 1)
      two_ok = (state.p2 != 2) | (state.owner == 2)
      return one_ok & two_ok

def mutual_exclusion(state):
  match state:
    case ProtocolState/State:
      if (state.p1 == 2) & (state.p2 == 2):
        return 0
      else:
        return 1

def step_action(state, action):
  match state:
    case ProtocolState/State:
      switch action:
        case 0:
          if state.p1 == 0:
            return ProtocolState/State { p1: 1, p2: state.p2, owner: state.owner }
          else:
            return ProtocolState/State { p1: state.p1, p2: state.p2, owner: state.owner }
        case 1:
          if (state.p1 == 1) & (state.owner == 0):
            return ProtocolState/State { p1: 2, p2: state.p2, owner: 1 }
          else:
            return ProtocolState/State { p1: state.p1, p2: state.p2, owner: state.owner }
        case 2:
          if (state.p1 == 2) & (state.owner == 1):
            return ProtocolState/State { p1: 0, p2: state.p2, owner: 0 }
          else:
            return ProtocolState/State { p1: state.p1, p2: state.p2, owner: state.owner }
        case 3:
          if state.p2 == 0:
            return ProtocolState/State { p1: state.p1, p2: 1, owner: state.owner }
          else:
            return ProtocolState/State { p1: state.p1, p2: state.p2, owner: state.owner }
        case 4:
          if (state.p2 == 1) & (state.owner == 0):
            return ProtocolState/State { p1: state.p1, p2: 2, owner: 2 }
          else:
            return ProtocolState/State { p1: state.p1, p2: state.p2, owner: state.owner }
        case _:
          if (state.p2 == 2) & (state.owner == 2):
            return ProtocolState/State { p1: state.p1, p2: 0, owner: 0 }
          else:
            return ProtocolState/State { p1: state.p1, p2: state.p2, owner: state.owner }

def check_transition(p1, p2, owner, action):
  s = ProtocolState/State { p1: p1, p2: p2, owner: owner }
  if safety_invariant(s) == 0:
    return 1
  else:
    next_s = step_action(s, action)
    return safety_invariant(next_s) & mutual_exclusion(next_s)
