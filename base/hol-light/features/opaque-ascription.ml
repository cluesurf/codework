(* Sealing Meters behind DISTANCE keeps type t abstract outside the module. *)
module type DISTANCE = sig
  type t
  val of_int : int -> t
  val add : t -> t -> t
  val to_int : t -> int
end;;

module Meters : DISTANCE = struct
  type t = int
  let of_int n = n
  let add a b = a + b
  let to_int n = n
end;;

(* Meters.of_int 3 + 4 fails to compile because Meters.t is not int. *)
let () =
  let sum = Meters.add (Meters.of_int 3) (Meters.of_int 4) in
  assert (Meters.to_int sum = 7);
  Printf.printf "%d\n" (Meters.to_int sum);;
