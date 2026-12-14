let log_here () = Printf.sprintf "%s:%d" __FILE__ __LINE__

let () =
  let location = log_here () in
  assert (String.length location > 0);
  print_endline location
