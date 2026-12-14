type node = { mutable value : int }

let () =
  let first = { value = 1 } in
  let second = { value = 1 } in
  let same = first in
  assert (first = second && first = same);
  assert (first == same);
  assert (not (first == second));
  Printf.printf "same_id=%b, distinct_id=%b\n" (first == same) (first == second)
