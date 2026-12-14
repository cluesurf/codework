use "code.sml";

val final_state_def = Define `
  final_state = <|
    process_one := Idle;
    process_two := Critical;
    lock_owner  := Second
  |>
`;

val trace_reachable = prove (
  `RTC step initial_state final_state`,
  rw [initial_state_def, final_state_def] >>
  irule (CONJUNCT2 RTC_RULES) >>
  qexists_tac `<| process_one := Waiting; process_two := Idle; lock_owner := Nobody |>` >>
  conj_tac >- metis_tac [step_rules] >>
  irule (CONJUNCT2 RTC_RULES) >>
  qexists_tac `<| process_one := Critical; process_two := Idle; lock_owner := First |>` >>
  conj_tac >- metis_tac [step_rules] >>
  irule (CONJUNCT2 RTC_RULES) >>
  qexists_tac `<| process_one := Idle; process_two := Idle; lock_owner := Nobody |>` >>
  conj_tac >- metis_tac [step_rules] >>
  irule (CONJUNCT2 RTC_RULES) >>
  qexists_tac `<| process_one := Idle; process_two := Waiting; lock_owner := Nobody |>` >>
  conj_tac >- metis_tac [step_rules] >>
  irule (CONJUNCT2 RTC_RULES) >>
  qexists_tac `<| process_one := Idle; process_two := Critical; lock_owner := Second |>` >>
  conj_tac >- metis_tac [step_rules] >>
  irule (CONJUNCT1 RTC_RULES)
);

val verify_trace_mutex = prove (
  `mutual_exclusion final_state`,
  metis_tac [reachable_mutual_exclusion, trace_reachable]
);

val _ = (
  print (thm_to_string initial_invariant ^ "\n");
  print (thm_to_string step_preserves_invariant ^ "\n");
  print (thm_to_string reachable_mutual_exclusion ^ "\n");
  print (thm_to_string verify_trace_mutex ^ "\n")
);
