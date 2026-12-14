(* Wildcards _ ignore the first and third components without binding warnings. *)
let middle (_, y, _) = y;;

let () =
  assert (middle (1, 42, 9) = 42);
  assert (middle ("a", "b", "c") = "b");
  Printf.printf "%d, %s\n" (middle (1, 42, 9)) (middle ("a", "b", "c"));;
