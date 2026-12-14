(* OCaml's standard Stdlib.result (Ok / Error) represents typed fallible outcomes. *)
let parse_port text =
  match int_of_string_opt text with
  | None -> Error "invalid port"
  | Some port when port < 1 || port > 65535 -> Error "out of range"
  | Some port -> Ok port;;

let () =
  assert (parse_port "8080" = Ok 8080);
  assert (parse_port "0" = Error "out of range");
  assert (parse_port "abc" = Error "invalid port");
  match parse_port "8080" with
  | Ok port -> Printf.printf "Ok(%d)\n" port
  | Error msg -> Printf.printf "Err(%s)\n" msg;;
