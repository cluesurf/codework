let inspect = function
  | (x, y) as whole -> (x + y, whole)

let () =
  let sum, (a, b) = inspect (3, 7) in
  Printf.printf "(%d, (%d, %d))\n" sum a b
