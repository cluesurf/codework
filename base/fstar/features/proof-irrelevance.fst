module ProofIrrelevance

let irrel_lemma (p : Type0) (p1 p2 : squash p) : Lemma (p1 == p2) = ()

let irrel_eq (p : Type0) (p1 p2 : squash p) : equals p1 p2 = Refl

let congruent_fn (#a : Type) (p : Type0) (f : squash p -> a) (p1 p2 : squash p)
  : Lemma (f p1 == f p2) = ()
