(* Parametric polymorphism abstracts over any element type 'a with full type safety. *)
let first_or_default (items : 'a list) (fallback : 'a) : 'a =
  match items with
  | head :: _ -> head
  | [] -> fallback;;

let () =
  assert (first_or_default [10; 20] 0 = 10);
  assert (first_or_default [] "none" = "none");
  Printf.printf "%d, %s\n"
    (first_or_default [10; 20] 0)
    (first_or_default [] "none");;
