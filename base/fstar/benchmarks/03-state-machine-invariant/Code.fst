module Code

type process_phase =
  | Idle
  | Waiting
  | Critical

type lock_owner =
  | Nobody
  | First
  | Second

type protocol_state = {
  process_one : process_phase;
  process_two : process_phase;
  lock_owner  : lock_owner;
}

type action =
  | RequestOne
  | EnterOne
  | LeaveOne
  | RequestTwo
  | EnterTwo
  | LeaveTwo

let initial_state : protocol_state = {
  process_one = Idle;
  process_two = Idle;
  lock_owner  = Nobody;
}

let safety_invariant (s : protocol_state) : prop =
  (s.process_one == Critical ==> s.lock_owner == First) /\
  (s.process_two == Critical ==> s.lock_owner == Second)

let mutual_exclusion (s : protocol_state) : prop =
  ~(s.process_one == Critical /\ s.process_two == Critical)

let step_action (s : protocol_state) (a : action) : Tot protocol_state =
  match a with
  | RequestOne ->
      if s.process_one = Idle then { s with process_one = Waiting } else s
  | EnterOne ->
      if s.process_one = Waiting && s.lock_owner = Nobody
      then { s with process_one = Critical; lock_owner = First }
      else s
  | LeaveOne ->
      if s.process_one = Critical && s.lock_owner = First
      then { s with process_one = Idle; lock_owner = Nobody }
      else s
  | RequestTwo ->
      if s.process_two = Idle then { s with process_two = Waiting } else s
  | EnterTwo ->
      if s.process_two = Waiting && s.lock_owner = Nobody
      then { s with process_two = Critical; lock_owner = Second }
      else s
  | LeaveTwo ->
      if s.process_two = Critical && s.lock_owner = Second
      then { s with process_two = Idle; lock_owner = Nobody }
      else s

let rec run_trace (s : protocol_state) (actions : list action)
  : Tot protocol_state (decreases actions) =
  match actions with
  | [] -> s
  | head :: tail -> run_trace (step_action s head) tail

let invariant_implies_mutex (s : protocol_state)
  : Lemma (requires safety_invariant s) (ensures mutual_exclusion s) =
  ()

let initial_invariant () : Lemma (safety_invariant initial_state) =
  ()

let step_preserves_invariant (s : protocol_state) (a : action)
  : Lemma (requires safety_invariant s) (ensures safety_invariant (step_action s a)) =
  ()

let rec trace_preserves_invariant (s : protocol_state) (actions : list action)
  : Lemma
      (requires safety_invariant s)
      (ensures safety_invariant (run_trace s actions))
      (decreases actions) =
  match actions with
  | [] -> ()
  | head :: tail ->
      step_preserves_invariant s head;
      trace_preserves_invariant (step_action s head) tail

let reachable_mutual_exclusion (actions : list action)
  : Lemma (mutual_exclusion (run_trace initial_state actions)) =
  initial_invariant ();
  trace_preserves_invariant initial_state actions;
  invariant_implies_mutex (run_trace initial_state actions)
