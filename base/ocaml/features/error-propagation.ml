let ( let* ) = Result.bind

let parse_port raw =
  match int_of_string_opt raw with
  | Some port when port >= 1 && port <= 65535 -> Ok port
  | _ -> Error "invalid port"

let check_privileged port =
  if port < 1024 then Error "privileged port" else Ok port

let open_port raw =
  let* port = parse_port raw in
  check_privileged port

let () =
  assert (open_port "8080" = Ok 8080);
  assert (open_port "80" = Error "privileged port")
