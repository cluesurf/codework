module GenericTypes

let first_or_default (#a : Type) (items : list a) (fallback : a) : a =
  match items with
  | [] -> fallback
  | head :: _ -> head

let verify_generics () : Lemma
  (first_or_default [10; 20] 0 == 10 /\
   first_or_default #string [] "none" == "none") = ()
