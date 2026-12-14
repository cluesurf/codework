module TypedHoles

open FStar.Tactics

// `dump` prints the hole's expected type (`int`) and local context
// (`f : int -> int`, `x : int`) before `exact` fills the synthesized term.
let apply_twice (f : int -> int) (x : int) : int =
  f (synth_by_tactic (fun () -> dump "hole"; exact (`(f x))))

let verify_twice () : Lemma (apply_twice (fun n -> n + 1) 4 == 6) = ()
