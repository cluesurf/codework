(* Hindley-Milner inference deduces all list, element, and accumulator types. *)
let numbers = [1; 2; 3];;
let doubled = List.map (fun value -> value * 2) numbers;;
let total = List.fold_left ( + ) 0 doubled;;

let () =
  assert (doubled = [2; 4; 6]);
  assert (total = 12);
  Printf.printf "%d\n" total;;
