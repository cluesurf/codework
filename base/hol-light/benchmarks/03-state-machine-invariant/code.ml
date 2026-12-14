let phase_INDUCT, phase_RECURSION =
  define_type "phase = Idle | Waiting | Critical";;

let owner_INDUCT, owner_RECURSION =
  define_type "owner = Nobody | First | Second";;

let state_INDUCT, state_RECURSION =
  define_type "state = State phase phase owner";;

let initial_state = new_definition
  `initial_state = State Idle Idle Nobody`;;

let safety_invariant = define
  `safety_invariant (State p1 p2 owner) <=>
     (p1 = Critical ==> owner = First) /\
     (p2 = Critical ==> owner = Second)`;;

let mutual_exclusion = define
  `mutual_exclusion (State p1 p2 owner) <=>
     ~(p1 = Critical /\ p2 = Critical)`;;

let step_RULES, step_INDUCT, step_CASES = new_inductive_definition
  `(!p2 owner. step (State Idle p2 owner) (State Waiting p2 owner)) /\
   (!p2. step (State Waiting p2 Nobody) (State Critical p2 First)) /\
   (!p2. step (State Critical p2 First) (State Idle p2 Nobody)) /\
   (!p1 owner. step (State p1 Idle owner) (State p1 Waiting owner)) /\
   (!p1. step (State p1 Waiting Nobody) (State p1 Critical Second)) /\
   (!p1. step (State p1 Critical Second) (State p1 Idle Nobody))`;;

let reachable_RULES, reachable_INDUCT, reachable_CASES = new_inductive_definition
  `reachable initial_state /\
   (!s s'. reachable s /\ step s s' ==> reachable s')`;;

let PHASE_DISTINCT = distinctness "phase";;
let OWNER_DISTINCT = distinctness "owner";;

let INVARIANT_IMPLIES_MUTEX = prove
  (`!s. safety_invariant s ==> mutual_exclusion s`,
   MATCH_MP_TAC state_INDUCT THEN
   REWRITE_TAC[safety_invariant; mutual_exclusion] THEN
   MESON_TAC[OWNER_DISTINCT]);;

let INITIAL_INVARIANT = prove
  (`safety_invariant initial_state`,
   REWRITE_TAC[initial_state; safety_invariant; PHASE_DISTINCT]);;

let STEP_PRESERVES_INVARIANT = prove
  (`!s s'. step s s' ==> safety_invariant s ==> safety_invariant s'`,
   MATCH_MP_TAC step_INDUCT THEN
   REWRITE_TAC[safety_invariant; PHASE_DISTINCT; OWNER_DISTINCT] THEN
   MESON_TAC[OWNER_DISTINCT]);;

let REACHABLE_INVARIANT = prove
  (`!s. reachable s ==> safety_invariant s`,
   MATCH_MP_TAC reachable_INDUCT THEN
   REWRITE_TAC[INITIAL_INVARIANT] THEN
   MESON_TAC[STEP_PRESERVES_INVARIANT]);;

let REACHABLE_MUTUAL_EXCLUSION = prove
  (`!s. reachable s ==> mutual_exclusion s`,
   MESON_TAC[REACHABLE_INVARIANT; INVARIANT_IMPLIES_MUTEX]);;
