module RecursiveTypes

type int_list =
  | Empty : int_list
  | Cons : head:int -> tail:int_list -> int_list

let rec sum_list (xs : int_list) : Tot int (decreases xs) =
  match xs with
  | Empty -> 0
  | Cons head tail -> head + sum_list tail

let sample : int_list = Cons 1 (Cons 2 (Cons 3 Empty))

let verify_sum () : Lemma (sum_list sample == 6 /\ sum_list Empty == 0) = ()
