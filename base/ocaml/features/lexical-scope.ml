let base = 10

let add_base x = x + base

let call_with_local_base () =
  let base = 100 in
  ignore base;
  add_base 5

let () =
  let result = call_with_local_base () in
  assert (result = 15);
  Printf.printf "%d\n" result
