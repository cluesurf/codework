#use "code.ml";;

let TRACE_REACHABLE = prove
  (`reachable (State Idle Critical Second)`,
   MESON_TAC[reachable_RULES; step_RULES; initial_state]);;

let VERIFY_TRACE_MUTEX = prove
  (`mutual_exclusion (State Idle Critical Second)`,
   MATCH_MP_TAC REACHABLE_MUTUAL_EXCLUSION THEN ACCEPT_TAC TRACE_REACHABLE);;

let () =
  print_thm INITIAL_INVARIANT; print_newline ();
  print_thm STEP_PRESERVES_INVARIANT; print_newline ();
  print_thm REACHABLE_MUTUAL_EXCLUSION; print_newline ();
  print_thm VERIFY_TRACE_MUTEX; print_newline ();;
