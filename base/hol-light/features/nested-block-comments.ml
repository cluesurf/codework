(* OCaml / HOL Light tracks block-comment nesting depth cleanly. *)
let active_value () =
  (* Outer disabled block
     (* Inner disabled computation: 100 + 200 *)
     still inside outer comment *)
  42;;

let () =
  assert (active_value () = 42);
  Printf.printf "%d\n" (active_value ());;
