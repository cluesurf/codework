type endpoint = { host : string; port : int }

let () =
  let host = "api.local" in
  let port = 443 in
  let endpoint = { host; port } in
  let { host; port } = endpoint in
  Printf.printf "%s:%d\n" host port
