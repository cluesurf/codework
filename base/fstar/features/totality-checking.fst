module TotalityChecking

let rec length (#a : Type) (xs : list a) : Tot nat (decreases xs) =
  match xs with
  | [] -> 0
  | _ :: tail -> 1 + length tail

let verify_length () : Lemma (length [1; 2; 3] == 3) = ()
