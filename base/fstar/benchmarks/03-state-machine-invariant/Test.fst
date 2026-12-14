module Test

open Code

let sample_trace : list action =
  [RequestOne; EnterOne; RequestTwo; LeaveOne; EnterTwo]

let verify_trace_state ()
  : Lemma (run_trace initial_state sample_trace ==
           { process_one = Idle; process_two = Critical; lock_owner = Second }) =
  assert_norm (run_trace initial_state sample_trace ==
               { process_one = Idle; process_two = Critical; lock_owner = Second })

let verify_trace_mutex ()
  : Lemma (mutual_exclusion (run_trace initial_state sample_trace)) =
  reachable_mutual_exclusion sample_trace
