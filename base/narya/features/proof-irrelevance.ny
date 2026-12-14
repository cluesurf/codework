-- Any two proofs of the same strict proposition are definitionally equal
def proofIrrel (P : Prop) (p1 p2 : P) : Id P p1 p2 :=
  refl p1
