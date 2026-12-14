module IndexedFamilies

type even : nat -> Type =
  | EvZero : even 0
  | EvStep : #n:nat -> even n -> even (n + 2)

let four_is_even : even 4 = EvStep (EvStep EvZero)

let rec even_is_div2 (#n : nat) (proof : even n)
  : Lemma (ensures n % 2 == 0) (decreases proof) =
  match proof with
  | EvZero -> ()
  | EvStep inner -> even_is_div2 inner

let odd_three_impossible (proof : even 3) : Lemma False =
  even_is_div2 proof
