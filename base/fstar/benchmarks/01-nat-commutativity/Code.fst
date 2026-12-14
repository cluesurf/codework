module Code

type unary =
  | Zero : unary
  | Succ : unary -> unary

let rec add_unary (a b : unary) : Tot unary (decreases a) =
  match a with
  | Zero -> b
  | Succ p -> Succ (add_unary p b)

let add_zero_left (a : unary) : Lemma (ensures add_unary Zero a == a) =
  ()

let rec add_zero_right (a : unary)
  : Lemma (ensures add_unary a Zero == a) (decreases a) =
  match a with
  | Zero -> ()
  | Succ p -> add_zero_right p

let rec add_succ_right (a b : unary)
  : Lemma (ensures add_unary a (Succ b) == Succ (add_unary a b)) (decreases a) =
  match a with
  | Zero -> ()
  | Succ p -> add_succ_right p b

let rec add_commutativity (a b : unary)
  : Lemma (ensures add_unary a b == add_unary b a) (decreases a) =
  match a with
  | Zero -> add_zero_right b
  | Succ p ->
      add_commutativity p b;
      add_succ_right b p
