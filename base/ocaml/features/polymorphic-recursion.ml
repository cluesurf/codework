type 'a nest =
  | Leaf of 'a
  | Branch of ('a * 'a) nest

let rec depth : 'a. 'a nest -> int = function
  | Leaf _ -> 0
  | Branch inner -> 1 + depth inner

let () =
  Printf.printf "%d\n" (depth (Leaf 1));
  Printf.printf "%d\n" (depth (Branch (Branch (Leaf ((1, 2), (3, 4))))))
