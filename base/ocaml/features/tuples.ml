let entry = ("Ada", 1843)

let () =
  let name = fst entry in
  let year = snd entry in
  assert (name = "Ada" && year = 1843);
  Printf.printf "%s (%d)\n" name year
