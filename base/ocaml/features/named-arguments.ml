let connect ~host ~port ~tls =
  let scheme = if tls then "https" else "http" in
  Printf.sprintf "%s://%s:%d" scheme host port

let () =
  let url = connect ~tls:true ~port:443 ~host:"example.com" in
  assert (url = "https://example.com:443");
  print_endline url
