(* Phase encoding: 0 = Idle, 1 = Waiting, 2 = Critical *)
(* Owner encoding: 0 = Nobody, 1 = First, 2 = Second *)

stadef is_phase (p: int) : bool = (0 <= p && p <= 2)
stadef is_owner (o: int) : bool = (0 <= o && o <= 2)

stadef safe (p1: int, p2: int, owner: int) : bool =
  is_phase (p1) && is_phase (p2) && is_owner (owner) &&
  (p1 != 2 || owner == 1) && (p2 != 2 || owner == 2)

stadef mutex (p1: int, p2: int) : bool =
  ~(p1 == 2 && p2 == 2)

datatype pstate (p1: int, p2: int, owner: int) =
  | PState (p1, p2, owner) of (int p1, int p2, int owner)

typedef SafeState =
  [p1,p2,owner:int | safe (p1, p2, owner)] pstate (p1, p2, owner)

prfn safe_implies_mutex {p1,p2,owner:int | safe (p1, p2, owner)} ()
  : [mutex (p1, p2)] void = ()

fun verify_safe_mutex {p1,p2,owner:int | safe (p1, p2, owner)}
  (state: pstate (p1, p2, owner)) : void = let
  prval () = safe_implies_mutex {p1, p2, owner} ()
in
  ()
end

fun initial_state () : SafeState =
  PState (0, 0, 0)

fun step_action (state: SafeState, action: int) : SafeState = let
  val PState (p1, p2, owner) = state
in
  if action = 0 then
    (if p1 = 0 then PState (1, p2, owner) else PState (p1, p2, owner))
  else if action = 1 then
    (if p1 = 1 && owner = 0 then PState (2, p2, 1) else PState (p1, p2, owner))
  else if action = 2 then
    (if p1 = 2 && owner = 1 then PState (0, p2, 0) else PState (p1, p2, owner))
  else if action = 3 then
    (if p2 = 0 then PState (p1, 1, owner) else PState (p1, p2, owner))
  else if action = 4 then
    (if p2 = 1 && owner = 0 then PState (p1, 2, 2) else PState (p1, p2, owner))
  else if action = 5 then
    (if p2 = 2 && owner = 2 then PState (p1, 0, 0) else PState (p1, p2, owner))
  else
    PState (p1, p2, owner)
end
