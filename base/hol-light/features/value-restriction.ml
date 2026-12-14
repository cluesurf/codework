(* Pure empty lists stay polymorphic; mutable ref cells monomorphize on first use. *)
let empty_list = [];;

let use_pure_empty () =
  (1 :: empty_list, "a" :: empty_list);;

let box = ref [];;

let () =
  box := [1];
  (* box := ["a"] is rejected statically because box now has type int list ref. *)
  let ints, strings = use_pure_empty () in
  assert (ints = [1] && strings = ["a"]);
  assert (!box = [1]);
  Printf.printf "%d, %s\n" (List.hd ints) (List.hd strings);;
