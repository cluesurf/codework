let quoted = {raw|she said "it's #ok#"|raw}

let () =
  assert (quoted = "she said \"it's #ok#\"");
  assert (String.length quoted = 20);
  Printf.printf "%s (%d)\n" quoted (String.length quoted)
