import code

def sample_trace() -> ActionList:
  Act{RequestOne{},
    Act{EnterOne{},
      Act{RequestTwo{},
        Act{LeaveOne{},
          Act{EnterTwo{}, End{}}}}}}

def verify_trace_mutex() -> Bool{mutual_exclusion(run_trace(initial_state(), sample_trace())) == True{}}:
  reachable_mutual_exclusion(sample_trace())

def main() -> Bool:
  mutual_exclusion(run_trace(initial_state(), sample_trace()))
