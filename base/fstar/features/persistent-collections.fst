module PersistentCollections

module Seq = FStar.Seq

let derive_version (base : Seq.seq int) (elem : int) : Seq.seq int & Seq.seq int =
  let next = Seq.snoc base elem in
  (base, next)

let base_items : Seq.seq int = Seq.seq_of_list [1; 2; 3]
let versions : Seq.seq int & Seq.seq int = derive_version base_items 4

let verify_persistent () : Lemma
  (Seq.length (fst versions) == 3 /\
   Seq.length (snd versions) == 4 /\
   Seq.index (snd versions) 3 == 4) = ()
