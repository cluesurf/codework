(* Signature ascription exposes only listed members and hides reset statically. *)
module type COUNTER_SIG = sig
  type t
  val zero : t
  val inc : t -> t
  val value : t -> int
end;;

module Counter : COUNTER_SIG = struct
  type t = int
  let zero = 0
  let inc count = count + 1
  let value count = count
  let reset _ = 0
end;;

(* Counter.reset Counter.zero is a compile-time unbound member error. *)
let () =
  assert (Counter.value (Counter.inc Counter.zero) = 1);
  Printf.printf "%d\n" (Counter.value (Counter.inc Counter.zero));;
