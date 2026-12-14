let one_million = 1_000_000

let () =
  assert (one_million = 1000000);
  Printf.printf "%b\n" (one_million = 1000000)
