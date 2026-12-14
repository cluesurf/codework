module ArrayBoundsChecking

module Seq = FStar.Seq

let read_at (nums : Seq.seq int) (index : nat) : option int =
  if index < Seq.length nums then Some (Seq.index nums index)
  else None

// Direct `Seq.index nums 5` fails static bounds verification at compile time.
let nums : Seq.seq int = Seq.seq_of_list [10; 20; 30]

let verify_bounds () : Lemma
  (read_at nums 2 == Some 30 /\ read_at nums 5 == None) = ()
