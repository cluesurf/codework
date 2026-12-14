type point_2d = float * float

let manhattan ((x, y) : point_2d) = Float.abs x +. Float.abs y

let () =
  let distance = manhattan (3.0, 4.0) in
  assert (distance = 7.0);
  Printf.printf "%.1f\n" distance
