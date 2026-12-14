(* Plain let bindings are immutable; explicit ref cells opt into mutation. *)
let base = 10;;
let next = base + 5;;
let count = ref 0;;

let () =
  count := !count + 1;
  count := !count + 1;
  assert (base = 10);
  assert (next = 15);
  assert (!count = 2);
  Printf.printf "%d, %d, %d\n" base next !count;;
