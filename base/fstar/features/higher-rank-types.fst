module HigherRankTypes

module L = FStar.List.Tot

let apply_to_both
  (transform : (#a:Type0 -> list a -> nat))
  (numbers : list int)
  (words : list string)
  : nat & nat =
  (transform numbers, transform words)

let pair_lengths : nat & nat =
  apply_to_both (fun #a xs -> L.length xs) [1; 2; 3] ["a"; "b"]

let verify_higher_rank () : Lemma (pair_lengths == (3, 2)) = ()
