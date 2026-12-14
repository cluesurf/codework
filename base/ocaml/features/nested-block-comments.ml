let active_value () =
  (* outer block comment containing an inner comment:
     (* disabled expression: 1 + "ignored" *)
     outer comment remains open until its matching closer *)
  42

let () = Printf.printf "%d\n" (active_value ())
