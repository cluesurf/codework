module DependentPatternMatching

type vec (a : Type) : nat -> Type =
  | Nil : vec a 0
  | Cons : #n:nat -> head:a -> tail:vec a n -> vec a (n + 1)

let safe_head (#a : Type) (#k : nat) (v : vec a (k + 1)) : a =
  match v with
  | Cons x _ -> x

// `safe_head Nil` is rejected statically because `0` cannot unify with `k + 1`.
let first : int = safe_head (Cons 10 Nil)

let verify_head () : Lemma (first == 10) = ()
