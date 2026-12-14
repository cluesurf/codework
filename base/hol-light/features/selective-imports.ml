(* Include a signature-restricted view to import only min and max without abs. *)
module Stats = struct
  let min a b = if a < b then a else b
  let max a b = if a > b then a else b
  let abs_val x = if x < 0 then -x else x
end;;

include (Stats : sig
  val min : int -> int -> int
  val max : int -> int -> int
end);;

(* Referencing abs_val (-3) here is an unbound-value compile error. *)
let () =
  assert (min 3 7 = 3);
  assert (max 3 7 = 7);
  Printf.printf "%d, %d\n" (min 3 7) (max 3 7);;
