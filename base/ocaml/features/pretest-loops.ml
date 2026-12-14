let halvings n =
  let current = ref n in
  let steps = ref 0 in
  while !current > 1 do
    current := !current / 2;
    incr steps
  done;
  !steps

let () =
  assert (halvings 16 = 4);
  assert (halvings 1 = 0);
  Printf.printf "%d, %d\n" (halvings 16) (halvings 1)
