module Stats = struct
  let minimum a b = if a < b then a else b
  let maximum a b = if a > b then a else b
  let absolute x = if x < 0 then -x else x
end

open (Stats : sig
  val minimum : int -> int -> int
  val maximum : int -> int -> int
end)

(* [absolute (-3)] is an unbound-value compile error because only [minimum] and [maximum] were opened. *)
let () =
  assert (minimum 3 7 = 3);
  assert (maximum 3 7 = 7);
  Printf.printf "%d, %d\n" (minimum 3 7) (maximum 3 7)
