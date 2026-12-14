module Code

let rec is_sorted (xs : list nat) : Tot bool (decreases xs) =
  match xs with
  | [] -> true
  | [_] -> true
  | x :: y :: rest -> x <= y && is_sorted (y :: rest)

let rec insert_sorted (x : nat) (xs : list nat) : Tot (list nat) (decreases xs) =
  match xs with
  | [] -> [x]
  | head :: tail ->
      if x <= head then x :: head :: tail
      else head :: insert_sorted x tail

let rec member (x : nat) (xs : list nat) : Tot bool (decreases xs) =
  match xs with
  | [] -> false
  | head :: tail -> x = head || member x tail

let rec insert_preserves_sorted (x : nat) (xs : list nat)
  : Lemma
      (requires is_sorted xs)
      (ensures is_sorted (insert_sorted x xs))
      (decreases xs) =
  match xs with
  | [] -> ()
  | [_] -> ()
  | a :: b :: rest ->
      if x <= a then ()
      else insert_preserves_sorted x (b :: rest)

let rec insert_membership (x y : nat) (xs : list nat)
  : Lemma
      (ensures member y (insert_sorted x xs) <==> (y = x \/ member y xs))
      (decreases xs) =
  match xs with
  | [] -> ()
  | head :: tail ->
      if x <= head then ()
      else insert_membership x y tail
