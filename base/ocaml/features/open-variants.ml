type event = ..

type event += Click of int

type event += Resize of int * int

let describe = function
  | Click count -> Printf.sprintf "click %d" count
  | Resize (width, height) -> Printf.sprintf "resize %dx%d" width height
  | _ -> "unknown"

let () =
  print_endline (describe (Click 2));
  print_endline (describe (Resize (800, 600)))
