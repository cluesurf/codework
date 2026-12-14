def check_all_actions(p1, p2, owner):
  bend action = 0:
    when action < 6:
      return check_transition(p1, p2, owner, action) & fork(action + 1)
    else:
      return 1

def check_all_owners(p1, p2):
  bend owner = 0:
    when owner < 3:
      return check_all_actions(p1, p2, owner) & fork(owner + 1)
    else:
      return 1

def check_all_p2(p1):
  bend p2 = 0:
    when p2 < 3:
      return check_all_owners(p1, p2) & fork(p2 + 1)
    else:
      return 1

def check_sample_trace():
  s0 = initial_state()
  s1 = step_action(s0, 0)
  s2 = step_action(s1, 1)
  s3 = step_action(s2, 3)
  s4 = step_action(s3, 2)
  s5 = step_action(s4, 4)
  return safety_invariant(s5) & mutual_exclusion(s5)

def check_all_p1():
  bend p1 = 0:
    when p1 < 3:
      return check_all_p2(p1) & fork(p1 + 1)
    else:
      return 1

def main:
  base_ok = safety_invariant(initial_state()) & mutual_exclusion(initial_state())
  trace_ok = check_sample_trace()
  step_ok = check_all_p1()
  return base_ok & trace_ok & step_ok
