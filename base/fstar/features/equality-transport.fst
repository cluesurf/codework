module EqualityTransport

type vec (a : Type) : nat -> Type =
  | VNil : vec a 0
  | VCons : #n:nat -> head:a -> tail:vec a n -> vec a (n + 1)

let transport (#n #m : nat) (eq : equals n m) (v : vec int n) : vec int m =
  match eq with
  | Refl -> v

let two_plus_one_eq : equals (2 + 1) 3 = Refl

let cast_vec (v : vec int (2 + 1)) : vec int 3 =
  transport two_plus_one_eq v

let verify_refl_transport (v : vec int 3) : Lemma (transport Refl v == v) = ()
