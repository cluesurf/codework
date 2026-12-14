let () =
  let value = "42" in
  let value = int_of_string value in
  let value = value * 2 in
  assert (value = 84);
  Printf.printf "%d\n" value
