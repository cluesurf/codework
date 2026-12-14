module type CounterSig = sig
  type t
  val zero : t
  val inc : t -> t
  val value : t -> int
end

module Counter : CounterSig = struct
  type t = int
  let zero = 0
  let inc n = n + 1
  let value n = n
  let reset _ = 0
end

let () =
  Printf.printf "%d\n" (Counter.value (Counter.inc Counter.zero))
  (* Counter.reset is hidden by CounterSig *)
