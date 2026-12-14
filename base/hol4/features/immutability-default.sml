val base = 10
val next = base + 5

(* Plain val bindings cannot be reassigned; explicit ref cells opt into mutation. *)
val count : int ref = ref 0
val _ = count := !count + 1
val _ = count := !count + 1

val summary = (base, next, !count)
val checked = (base = 10) andalso (next = 15) andalso (!count = 2)
