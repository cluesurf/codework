module DependentPairs

type vec (a : Type) : nat -> Type =
  | VNil : vec a 0
  | VCons : #n:nat -> head:a -> tail:vec a n -> vec a (n + 1)

let rec filter_pos (xs : list int) : Tot (k:nat & vec int k) (decreases xs) =
  match xs with
  | [] -> (| 0, VNil |)
  | x :: rest ->
      let (| k, ys |) = filter_pos rest in
      if x > 0 then (| k + 1, VCons x ys |)
      else (| k, ys |)

let verify_filter () : Lemma
  (dfst (filter_pos [-1; 4; 0; 7]) == 2 /\
   dfst (filter_pos [-3]) == 0) = ()
