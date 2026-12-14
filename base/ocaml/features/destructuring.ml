type point = { x : int; y : int }

let () =
  let { x; y } = { x = 3; y = 4 } in
  let name, score = ("Ada", 42) in
  Printf.printf "%s: (%d, %d) -> %d\n" name x y score
