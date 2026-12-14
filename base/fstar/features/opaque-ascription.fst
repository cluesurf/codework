module Meters

// Companion interface `Meters.fsti` declares `val t : Type0` abstractly,
// sealing the `t = int` representation so `Meters.of_int 3 + 4` fails to typecheck.
type t = int

val of_int : int -> t
let of_int n = n

val add : t -> t -> t
let add a b = a + b

val to_int : t -> int
let to_int m = m

let verify_meters () : Lemma (to_int (add (of_int 3) (of_int 4)) == 7) = ()
