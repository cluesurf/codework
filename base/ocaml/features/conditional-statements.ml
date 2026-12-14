let record_sign n log =
  if n > 0 then log := !log @ [ "pos" ]
  else if n = 0 then log := !log @ [ "zero" ]
  else log := !log @ [ "neg" ]

let () =
  let log = ref [] in
  record_sign 4 log;
  record_sign 0 log;
  record_sign (-9) log;
  assert (!log = [ "pos"; "zero"; "neg" ]);
  print_endline (String.concat ", " !log)
