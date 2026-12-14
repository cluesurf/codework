open HolKernel boolLib bossLib relationTheory;

val _ = Datatype `process_phase = Idle | Waiting | Critical`;
val _ = Datatype `lock_owner = Nobody | First | Second`;

val _ = Datatype `
  protocol_state = <|
    process_one : process_phase;
    process_two : process_phase;
    lock_owner  : lock_owner
  |>
`;

val initial_state_def = Define `
  initial_state = <|
    process_one := Idle;
    process_two := Idle;
    lock_owner  := Nobody
  |>
`;

val safety_invariant_def = Define `
  safety_invariant s <=>
    (s.process_one = Critical ==> s.lock_owner = First) /\
    (s.process_two = Critical ==> s.lock_owner = Second)
`;

val mutual_exclusion_def = Define `
  mutual_exclusion s <=>
    ~(s.process_one = Critical /\ s.process_two = Critical)
`;

val (step_rules, step_ind, step_cases) = Hol_reln `
  (!p2 owner.
    step <| process_one := Idle; process_two := p2; lock_owner := owner |>
         <| process_one := Waiting; process_two := p2; lock_owner := owner |>) /\
  (!p2.
    step <| process_one := Waiting; process_two := p2; lock_owner := Nobody |>
         <| process_one := Critical; process_two := p2; lock_owner := First |>) /\
  (!p2.
    step <| process_one := Critical; process_two := p2; lock_owner := First |>
         <| process_one := Idle; process_two := p2; lock_owner := Nobody |>) /\
  (!p1 owner.
    step <| process_one := p1; process_two := Idle; lock_owner := owner |>
         <| process_one := p1; process_two := Waiting; lock_owner := owner |>) /\
  (!p1.
    step <| process_one := p1; process_two := Waiting; lock_owner := Nobody |>
         <| process_one := p1; process_two := Critical; lock_owner := Second |>) /\
  (!p1.
    step <| process_one := p1; process_two := Critical; lock_owner := Second |>
         <| process_one := p1; process_two := Idle; lock_owner := Nobody |>)
`;

val invariant_implies_mutex = prove (
  `!s. safety_invariant s ==> mutual_exclusion s`,
  rw [safety_invariant_def, mutual_exclusion_def] >>
  spose_not_then strip_assume_tac >> fs []
);

val initial_invariant = prove (
  `safety_invariant initial_state`,
  rw [safety_invariant_def, initial_state_def]
);

val step_preserves_invariant = prove (
  `!s s'. step s s' ==> safety_invariant s ==> safety_invariant s'`,
  HO_MATCH_MP_TAC step_ind >>
  rw [safety_invariant_def] >>
  metis_tac []
);

val reachable_invariant = prove (
  `!s. RTC step initial_state s ==> safety_invariant s`,
  HO_MATCH_MP_TAC RTC_INDUCT >>
  rw [initial_invariant] >>
  metis_tac [step_preserves_invariant]
);

val reachable_mutual_exclusion = prove (
  `!s. RTC step initial_state s ==> mutual_exclusion s`,
  metis_tac [reachable_invariant, invariant_implies_mutex]
);
