let empty_list = []

let use_pure_empty () =
  (1 :: empty_list, "a" :: empty_list)

(* Mutable reference gets a weak type variable, locked on first concrete use *)
let box = ref []

let () =
  let ints, strings = use_pure_empty () in
  box := [1];
  Printf.printf "%d %s %d\n" (List.hd ints) (List.hd strings) (List.length !box)
