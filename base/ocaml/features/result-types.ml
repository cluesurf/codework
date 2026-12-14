let parse_port text =
  match int_of_string_opt text with
  | None -> Error "invalid port"
  | Some port when port >= 1 && port <= 65535 -> Ok port
  | Some _ -> Error "out of range"
