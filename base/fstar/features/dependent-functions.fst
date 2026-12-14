module DependentFunctions

type vec (a : Type) : nat -> Type =
  | VNil : vec a 0
  | VCons : #n:nat -> head:a -> tail:vec a n -> vec a (n + 1)

let head (#a : Type) (#n : nat) (xs : vec a (n + 1)) : a =
  match xs with
  | VCons x _ -> x

let first_element : int = head (VCons 10 (VCons 20 VNil))
// `head VNil` is rejected statically because `0` cannot satisfy `n + 1`.

let verify_head () : Lemma (first_element == 10) = ()
