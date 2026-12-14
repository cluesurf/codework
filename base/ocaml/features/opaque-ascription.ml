module type DISTANCE = sig
  type t

  val of_int : int -> t
  val add : t -> t -> t
  val to_int : t -> int
end

module Meters : DISTANCE = struct
  type t = int

  let of_int n = n
  let add a b = a + b
  let to_int m = m
end

(* [Meters.of_int 3 + 4] fails compilation because [Meters.t] is opaque. *)
let () =
  let total = Meters.to_int (Meters.add (Meters.of_int 3) (Meters.of_int 4)) in
  assert (total = 7);
  Printf.printf "%d\n" total
