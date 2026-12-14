let pair_identity () =
  let id x = x in
  (id 42, id "ok")

let () =
  let number, label = pair_identity () in
  Printf.printf "(%d, %s)\n" number label
